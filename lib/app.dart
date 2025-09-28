import 'package:deep_flutter/page/LoginScreen.dart';
import 'package:deep_flutter/page/chat_screen.dart';
import 'package:deep_flutter/page/intro_screen.dart'; // Importar la pantalla de introducción

import 'package:deep_flutter/viewmodel/chat_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    // El MultiProvider envuelve toda la aplicación para que ChatViewModel
    // esté disponible en todas las pantallas
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatViewModel())
      ], 
      child: MaterialApp(
        // No necesitas definir el tema aquí ya que se define en MainApp
        debugShowCheckedModeBanner: false,
        home: LoginScreen(), // Comienza con la pantalla de login
        routes: {
          '/intro': (context) => const IntroScreen(), // Vista de introducción
          '/chat': (context) => const ChatScreen(),   // Vista de chat
        },
      ),
    );
  }
}

