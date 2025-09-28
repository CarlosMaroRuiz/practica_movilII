import 'package:deep_flutter/model/message_model.dart';
import 'package:deep_flutter/services/screen_security_services.dart';

import 'package:deep_flutter/viewmodel/chat_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Activar protección contra capturas de pantalla al entrar a esta vista
    ScreenSecurityService.enableProtection();
  }

  @override
  void dispose() {
    // Desactivar protección al salir de esta vista


    
    context.read<ChatViewModel>().disposeVM();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chatVM = context.watch<ChatViewModel>();

    return Scaffold(
      backgroundColor: const Color(0xFF121218),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A22),
        title: const Text('DeepSeek', style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Navegar de regreso a la pantalla de introducción
            Navigator.of(context).pushReplacementNamed('/intro');
          },
        ),
      ),
      body: Column(
        children: [
          // Lista de mensajes
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: chatVM.messages.length,
              itemBuilder: (context, index) {
                final Message message = chatVM.messages[index];
                final isUser = message.role == 'user';

                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isUser 
                          ? const Color(0xFF2A2A2F)
                          : const Color(0xFF6A2AEA),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      message.content,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),

          // Indicador de carga
          if (chatVM.isStreaming)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                children: [
                  SizedBox(width: 16),
                  Text("Generando respuesta...",
                      style: TextStyle(color: Colors.white70)),
                  SizedBox(width: 8),
                  SizedBox(
                    width: 12,
                    height: 12,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF6A2AEA)),
                    ),
                  ),
                ],
              ),
            ),

          // Input
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: const BoxDecoration(color: Color(0xFF1A1A22)),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: const InputDecoration(
                      hintText: 'Escribe un mensaje...',
                      hintStyle: TextStyle(color: Colors.white54),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF2A2A2F)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF2A2A2F)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF6A2AEA)),
                      ),
                      filled: true,
                      fillColor: Color(0xFF2A2A2F),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    style: const TextStyle(color: Colors.white),
                    cursorColor: Color(0xFF6A2AEA),
                    enabled: !chatVM.isStreaming,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF6A2AEA),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: chatVM.isStreaming
                        ? null
                        : () {
                            final text = _messageController.text.trim();
                            if (text.isNotEmpty) {
                              chatVM.sendMessage(text);
                              _messageController.clear();
                            }
                          },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}