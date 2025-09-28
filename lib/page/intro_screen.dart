import 'package:deep_flutter/services/screen_security_services.dart';
import 'package:flutter/material.dart';


class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  
  @override
  void initState() {
    super.initState();
    ScreenSecurityService.enableProtection();
  }

  @override
  void dispose() {
  
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121218),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A22),
        title: const Text('Bienvenido a DeepSeek', style: TextStyle(color: Colors.white)),
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pushReplacementNamed('/chat');
            },
            child: const Text(
              'Saltar',
              style: TextStyle(color: Color(0xFF6A2AEA)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (int page) {
                setState(() {
                  _currentPage = page;
                });
              },
              children: [
                _buildIntroPage(
                  title: '¿Qué es DeepSeek?',
                  description: 'DeepSeek es un modelo de lenguaje avanzado diseñado para entender y generar texto en múltiples idiomas con capacidades de razonamiento, creatividad y utilidad práctica.',
                  icon: Icons.auto_awesome,
                ),
                _buildIntroPage(
                  title: 'Potentes Capacidades',
                  description: 'Desde responder preguntas complejas hasta ayudar con la escritura creativa, DeepSeek puede asistirte en múltiples tareas. Genera código, analiza textos y mantiene conversaciones naturales.',
                  icon: Icons.psychology,
                ),
                _buildIntroPage(
                  title: 'Conocimiento Amplio',
                  description: 'DeepSeek tiene acceso a una amplia base de conocimientos que abarca ciencias, humanidades, tecnología, artes y muchos otros campos, permitiéndole proporcionar respuestas informadas.',
                  icon: Icons.school,
                ),
                _buildIntroPage(
                  title: '¡Comienza a Chatear!',
                  description: 'Ahora que conoces DeepSeek, es momento de iniciar una conversación. ¡Haz clic en "Comenzar" para empezar a chatear!',
                  icon: Icons.chat_bubble_outline,
                  showButton: true,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < 4; i++)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4.0),
                    height: 8,
                    width: _currentPage == i ? 24 : 8,
                    decoration: BoxDecoration(
                      color: _currentPage == i 
                          ? const Color(0xFF6A2AEA) 
                          : const Color(0xFF2A2A2F),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntroPage({
    required String title, 
    required String description, 
    required IconData icon, 
    bool showButton = false
  }) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 100,
            color: const Color(0xFF6A2AEA),
          ),
          const SizedBox(height: 40),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Text(
            description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 16,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          if (showButton) ...[
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacementNamed('/chat');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6A2AEA),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Comenzar',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}