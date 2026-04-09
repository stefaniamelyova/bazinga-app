import '../../../core/models/sarcasm_result.dart';

class ChatMessage {
  final String text;
  final DateTime timestamp;
  final bool isUserMessage;
  final bool isLoading;
  final SarcasmResult? reply;
  final String? gifPath;

  ChatMessage({
    required this.text,
    this.isUserMessage = true,
    this.isLoading = false,
    this.reply,
    this.gifPath,
  }) : timestamp = DateTime.now();

  ChatMessage copyWith({
    bool? isLoading,
    SarcasmResult? reply,
    String? gifPath,
  }) {
    return ChatMessage(
      text: text,
      isUserMessage: isUserMessage,
      isLoading: isLoading ?? this.isLoading,
      reply: reply ?? this.reply,
      gifPath: gifPath ?? this.gifPath,
    );
  }
}
