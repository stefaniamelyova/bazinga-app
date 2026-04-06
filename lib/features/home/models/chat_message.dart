class ChatMessage {
  final String text;
  final DateTime timestamp;

  ChatMessage({required this.text}) : timestamp = DateTime.now();
}
