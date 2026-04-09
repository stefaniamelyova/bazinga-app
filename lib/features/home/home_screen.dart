import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/services/gif_picker.dart';
import '../../core/services/sarcasm_service.dart';
import 'models/chat_message.dart';
import 'widgets/app_drawer.dart';
import 'widgets/chat_bubble.dart';
import 'widgets/reply_bubble.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _textController = TextEditingController();
  final _scrollController = ScrollController();
  final _sarcasmService = SarcasmService();
  final List<ChatMessage> _messages = [];

  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _pulseAnimation = Tween<double>(begin: 0.4, end: 0.6).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _sarcasmService.dispose();
    _textController.dispose();
    _scrollController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  List<({String text, int percentage})> _buildHistory() {
    final result = <({String text, int percentage})>[];
    for (var i = 0; i < _messages.length - 1; i++) {
      final msg = _messages[i];
      final next = _messages[i + 1];
      if (msg.isUserMessage && !next.isUserMessage && next.reply != null) {
        result.add((text: msg.text, percentage: next.reply!.percentage));
      }
    }
    return result;
  }

  void _send() async {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    final history = _buildHistory();
    final replyMessage = ChatMessage(
      text: '',
      isUserMessage: false,
      isLoading: true,
    );

    setState(() {
      _messages.add(ChatMessage(text: text));
      _messages.add(replyMessage);
    });
    _textController.clear();
    _scrollToBottom();

    final result = await _sarcasmService.analyse(text, history: history);
    if (!mounted) return;

    final replyIndex = _messages.indexOf(replyMessage);
    setState(() {
      _messages[replyIndex] = replyMessage.copyWith(
        isLoading: false,
        reply: result,
        gifPath: GifPicker.pick(result.percentage),
      );
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: AppColors.background,
        drawer: const AppDrawer(),
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(child: _buildChatArea()),
              _buildInputBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 16, 8),
      child: Row(
        children: [
          ShaderMask(
            shaderCallback: (bounds) =>
                AppColors.brandHorizontal.createShader(bounds),
            blendMode: BlendMode.srcIn,
            child: Text('BAZINGA', style: AppTextStyles.brandName),
          ),
          const Spacer(),
          AnimatedOpacity(
            opacity: _messages.isNotEmpty ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                onPressed: _messages.isNotEmpty
                    ? () => setState(() => _messages.clear())
                    : null,
                icon: Icon(
                  Icons.delete_outline_rounded,
                  size: 20,
                  color: AppColors.textPrimary.withValues(alpha: 0.7),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              icon: Icon(
                Icons.menu_rounded,
                size: 20,
                color: AppColors.textPrimary.withValues(alpha: 0.7),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatArea() {
    if (_messages.isEmpty) {
      return Center(
        child: FadeTransition(
          opacity: _pulseAnimation,
          child: Text(
            'PASTE YOUR CONVERSATION HERE',
            style: AppTextStyles.emptyState,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: _messages.length,
      itemBuilder: (_, i) {
          final msg = _messages[i];
          return msg.isUserMessage
              ? ChatBubble(message: msg)
              : ReplyBubble(message: msg);
        },
    );
  }

  Widget _buildInputBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _textController,
                style: AppTextStyles.onboardingBody,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _send(),
                maxLines: 4,
                minLines: 1,
                decoration: InputDecoration(
                  hintText: 'TYPE ANYTHING',
                  hintStyle: AppTextStyles.inputHint,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(5),
              child: ValueListenableBuilder<TextEditingValue>(
                valueListenable: _textController,
                builder: (_, value, _) {
                  final isTyping = value.text.isNotEmpty;
                  return _AnalyseButton(
                    isTyping: isTyping,
                    onTap: _send,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnalyseButton extends StatefulWidget {
  final bool isTyping;
  final VoidCallback onTap;

  const _AnalyseButton({required this.isTyping, required this.onTap});

  @override
  State<_AnalyseButton> createState() => _AnalyseButtonState();
}

class _AnalyseButtonState extends State<_AnalyseButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _pressed ? 0.96 : 1.0,
      duration: const Duration(milliseconds: 120),
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          height: 40,
          width: widget.isTyping ? 40 : 114,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            gradient: AppColors.brandHorizontal,
            borderRadius: BorderRadius.circular(20),
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            child: widget.isTyping
                ? const Icon(
                    Icons.arrow_upward_rounded,
                    color: Colors.white,
                    size: 20,
                    key: ValueKey('icon'),
                  )
                : Row(
                    key: const ValueKey('full'),
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'ANALYSE',
                        style: AppTextStyles.buttonLabel.copyWith(
                          fontSize: 11,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
