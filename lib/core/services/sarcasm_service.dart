import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/sarcasm_result.dart';

class SarcasmService {
  static const _url = 'http://localhost:11434/api/generate';
  static const _model = 'gemma3:4b';
  static const _timeout = Duration(seconds: 30);

  static const _networkFallback = SarcasmResult(
    percentage: 0,
    message: 'The network is being uncooperative. Not unlike Penny.',
  );

  static const _parseFallback = SarcasmResult(
    percentage: 0,
    message: 'My analysis was inconclusive. Highly unusual.',
  );

  static const _systemPrompt =
      'You are Sheldon Cooper. Detect sarcasm. Reply ONLY with raw JSON, no markdown.\n'
      'Format: {"percentage": <0-100>, "message": "<quip>"}\n'
      '\n'
      'Sarcasm indicators (raise the score):\n'
      '- exaggerated enthusiasm ("I LOVE", "Oh WOW", "SO great")\n'
      '- obvious complaints framed as positives\n'
      '- clearly impossible claims stated as fact\n'
      '\n'
      'Sincerity indicators (lower the score):\n'
      '- plain factual statements\n'
      '- neutral or mildly positive phrasing with no contrast\n'
      '- specific detail suggesting genuine experience\n'
      '\n'
      'Calibration:\n'
      '"I had a nice walk" = 6%\n'
      '"I enjoy spending time with family" = 9%\n'
      '"Oh sure, I LOVE Mondays" = 95%\n'
      '"Wow, yet another meeting, how thrilling" = 92%\n'
      '\n'
      'Quip style: MAX 10 words. Dry. Sheldon. No analysis.\n'
      'Good examples: "Bazinga.", "Confirmed. Shocking nobody.", '
      '"Sincerity detected. Remarkable.", "The sarcasm is strong with this one."';

  final http.Client _client;

  SarcasmService({http.Client? client}) : _client = client ?? http.Client();

  Future<SarcasmResult> analyse(
    String text, {
    List<({String text, int percentage})> history = const [],
  }) async {
    try {
      final response = await _client
          .post(
            Uri.parse(_url),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'model': _model,
              'stream': false,
              'system': _systemPrompt,
              'prompt': _buildPrompt(text, history),
            }),
          )
          .timeout(_timeout);

      return _parseResponse(response.body);
    } catch (_) {
      return _networkFallback;
    }
  }

  String _buildPrompt(
    String text,
    List<({String text, int percentage})> history,
  ) {
    final buffer = StringBuffer('Analyse this text for sarcasm: "$text"');

    if (history.isNotEmpty) {
      final recent =
          history.length > 5 ? history.sublist(history.length - 5) : history;
      buffer.write('\n\nFor context, previous analyses in this session:');
      for (final item in recent) {
        buffer.write('\n- "${item.text}" → ${item.percentage}% sarcastic');
      }
      buffer.write(
        '\n\nUse this context to inform your wit — you may reference patterns or trends you have observed.',
      );
    }

    return buffer.toString();
  }

  SarcasmResult _parseResponse(String responseBody) {
    try {
      final outer = jsonDecode(responseBody) as Map<String, dynamic>;
      final raw = outer['response'] as String;
      final match = RegExp(r'\{.*\}', dotAll: true).firstMatch(raw);
      final inner = jsonDecode(match!.group(0)!) as Map<String, dynamic>;
      return SarcasmResult(
        percentage: inner['percentage'] as int,
        message: inner['message'] as String,
      );
    } catch (_) {
      return _parseFallback;
    }
  }

  void dispose() => _client.close();
}
