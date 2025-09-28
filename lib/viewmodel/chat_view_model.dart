import 'dart:async';
import 'package:deep_flutter/model/message_model.dart';
import 'package:flutter/material.dart';
import '../services/deepseek_services.dart';


class ChatViewModel extends ChangeNotifier {
  final List<Message> _messages = [];
  List<Message> get messages => _messages;

  bool _isStreaming = false;
  bool get isStreaming => _isStreaming;

  StreamSubscription? _streamSubscription;

  void disposeVM() {
    _streamSubscription?.cancel();
  }

  void sendMessage(String userMessage) {
    if (userMessage.trim().isEmpty) return;

    // Agregar mensaje del usuario
    _messages.add(Message(role: 'user', content: userMessage));

    // Agregar mensaje vacío del asistente
    _messages.add(Message(role: 'assistant', content: ''));
    _isStreaming = true;
    notifyListeners();

    // Iniciar streaming
    final stream = sendDeepSeekStreamRequest(userMessage);
    _streamSubscription = stream.listen(
      (response) {
        _messages.last.content = response;
        notifyListeners();
      },
      onDone: () {
        _isStreaming = false;
        notifyListeners();
        _streamSubscription = null;
      },
      onError: (error) {
        _messages.last.content = "Error: $error";
        _isStreaming = false;
        notifyListeners();
        _streamSubscription = null;
      },
    );
  }
}
