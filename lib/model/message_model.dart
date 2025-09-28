class Message {
  final String role; // 'user' o 'assistant'
  String content;

  Message({required this.role, required this.content});
}
