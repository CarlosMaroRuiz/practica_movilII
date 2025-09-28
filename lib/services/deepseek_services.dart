import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

// Función que devuelve un Stream para recibir la respuesta por partes
Stream<String> sendDeepSeekStreamRequest(String userMessage) async* {
  // Obtener API key desde el archivo .env
  final apiKey = dotenv.env['DEEPSEEK_API_KEY'];
  
  if (apiKey == null || apiKey.isEmpty) {
    yield 'Error: API key no encontrada en el archivo .env';
    return;
  }
  
  // Define la URL de la API
  final url = Uri.parse('https://api.deepseek.com/chat/completions');
  
  // Define el cuerpo de la petición con stream: true
  final body = jsonEncode({
    "model": "deepseek-chat",
    "messages": [
      {"role": "system", "content": dotenv.env['SYSTEM_PROMPT'] ?? "You are a helpful assistant."},
      {"role": "user", "content": userMessage}
    ],
    "stream": true 
  });

  try {
    // Crear cliente HTTP para streaming
    final request = http.Request('POST', url);
    request.headers['Content-Type'] = 'application/json';
    request.headers['Authorization'] = 'Bearer $apiKey';
    request.body = body;
    
    // Enviar la petición y obtener el stream
    final streamedResponse = await request.send();
    
    if (streamedResponse.statusCode != 200) {
      final responseBody = await streamedResponse.stream.bytesToString();
      yield 'Error: ${streamedResponse.statusCode}\n$responseBody';
      return;
    }
    
    // Procesar el stream byte por byte
    String buffer = '';
    String accumulated = '';
    
    await for (var chunk in streamedResponse.stream) {
      buffer += utf8.decode(chunk);
      
      // Procesar líneas completas (formato Server-Sent Events)
      while (buffer.contains('\n')) {
        final index = buffer.indexOf('\n');
        final line = buffer.substring(0, index);
        buffer = buffer.substring(index + 1);
        
        if (line.startsWith('data: ')) {
          final data = line.substring(6);
          
          // Si es [DONE], terminar el stream
          if (data.trim() == '[DONE]') {
            break;
          }
          
          try {
            final json = jsonDecode(data);
            // Extraer el texto del chunk (puede variar según la estructura exacta de la API)
            final String? contentDelta = json['choices']?[0]?['delta']?['content'];
            
            if (contentDelta != null) {
              accumulated += contentDelta;
              yield accumulated; // Emitir el texto acumulado hasta el momento
            }
          } catch (e) {
            // Ignorar líneas que no se pueden decodificar
          }
        }
      }
    }
    
    // Si no hubo respuesta
    if (accumulated.isEmpty) {
      yield 'No se recibió respuesta del modelo.';
    }
    
  } catch (e) {
    yield 'Error en la conexión: $e';
  }
}