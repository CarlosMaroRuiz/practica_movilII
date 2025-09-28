import 'package:deep_flutter/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  // Inicializa Flutter
  WidgetsFlutterBinding.ensureInitialized();
  
  // Cargar las variables de entorno antes de iniciar la app
  await dotenv.load(fileName: ".env");
  
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DeepSeek Chat',
      debugShowCheckedModeBanner: false, // Quitar la cinta de debug
      theme: ThemeData.dark().copyWith(
        // Colores principales
        scaffoldBackgroundColor: const Color(0xFF121218), // Fondo muy oscuro
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A1A22),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        
        // Esquema de colores
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF6A2AEA),       // Color púrpura principal
          secondary: Color(0xFF6A2AEA),     // Color secundario
          surface: Color(0xFF1A1A22),       // Superficies (tarjetas, etc)
          background: Color(0xFF121218),    // Fondo de la app
          error: Color(0xFFE15554),         // Color de error
          onPrimary: Colors.white,          // Texto sobre primario
          onSecondary: Colors.white,        // Texto sobre secundario
          onSurface: Colors.white,          // Texto sobre superficies
          onBackground: Colors.white,       // Texto sobre fondo
          onError: Colors.white,            // Texto sobre error
        ),
        
        // Estilo de texto
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white),
          titleMedium: TextStyle(color: Colors.white),
        ),
        
        // Inputs y campos
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF2A2A2F),
          hintStyle: const TextStyle(color: Colors.white54),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF2A2A2F)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF2A2A2F)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF6A2AEA), width: 2),
          ),
        ),
        
        // Iconos
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        
        // Botones
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6A2AEA),
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: const App(), // Usamos App como punto de entrada
    );
  }
}