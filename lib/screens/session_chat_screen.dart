import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:uuid/uuid.dart';

import '../constants/sizes.dart';
import '../constants/spacing.dart';
import '../models/chat_message_model.dart';
import '../theme/colors.dart';
import '../widgets/animated_background.dart';
import '../widgets/audio_player_widget.dart';

const _uuid = Uuid();

/// Full-screen therapeutic chat session.
///
/// Reached from the Home screen's "Start Session" action or the Sessions
/// tab's "New Session" action. Message sending currently simulates a
/// response locally; wiring this up to a real backend is tracked as a
/// follow-up (see README > Next Steps).
class SessionChatScreen extends StatefulWidget {
  const SessionChatScreen({super.key});

  @override
  State<SessionChatScreen> createState() => _SessionChatScreenState();
}

class _SessionChatScreenState extends State<SessionChatScreen>
    with TickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final AnimationController _ambientController;

  bool _isAudioPlaying = true;

  final List<ChatMessage> _messages = [
    ChatMessage(
      id: _uuid.v4(),
      text:
          "I hear how heavy this feels. Let's unpack it together. "
          'What do you think triggered his reaction?',
      sender: ChatSender.ai,
      timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _ambientController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();
    _messageController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _ambientController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        ChatMessage(
          id: _uuid.v4(),
          text: text,
          sender: ChatSender.user,
          timestamp: DateTime.now(),
        ),
      );
      _messageController.clear();
    });
    _scrollToBottom();

    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() {
        _messages.add(
          ChatMessage(
            id: _uuid.v4(),
            text:
                "That's a valid feeling. Many parents experience this — "
                "you're not alone in it.",
            sender: ChatSender.ai,
            timestamp: DateTime.now(),
          ),
        );
      });
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedBackground(
            ambientController: _ambientController,
            style: BackgroundStyle.bridge,
          ),
          Column(
            children: [
              _buildTopBar(context),
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.lg,
                  ),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) =>
                      _MessageBubble(message: _messages[index]),
                ),
              ),
              _buildMessageInput(context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: const Icon(Icons.close_rounded, color: AppColors.sand),
                ),
                Expanded(
                  child: Text(
                    'BRIDGE',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.sand,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            AudioPlayerWidget(
              title: 'Ambient Session Audio',
              subtitle: 'Very slow, calming instrumental',
              isPlaying: _isAudioPlaying,
              onPlayPause: () =>
                  setState(() => _isAudioPlaying = !_isAudioPlaying),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput(BuildContext context) {
    final hasText = _messageController.text.trim().isNotEmpty;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                minLines: 1,
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
                style: Theme.of(context).textTheme.bodyMedium,
                decoration: InputDecoration(
                  hintText: "Share what's on your mind...",
                  filled: true,
                  fillColor: AppColors.white.withValues(alpha: 0.92),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm + 4,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusXl),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            _SendButton(enabled: hasText, onTap: _sendMessage),
          ],
        ),
      ),
    );
  }
}

class _SendButton extends StatelessWidget {
  final bool enabled;
  final VoidCallback onTap;

  const _SendButton({required this.enabled, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.avatarSm + 16,
      height: AppSizes.avatarSm + 16,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.terracotta,
        boxShadow: [
          BoxShadow(
            color: AppColors.terracotta.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? onTap : null,
          customBorder: const CircleBorder(),
          child: Icon(
            enabled ? Icons.send_rounded : Icons.mic_rounded,
            color: AppColors.white,
            size: AppSizes.iconMd,
          ),
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.sender == ChatSender.user;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Align(
        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
        child:
            Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.75,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm + 4,
                  ),
                  decoration: BoxDecoration(
                    color: isUser ? AppColors.teal : AppColors.sand,
                    borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withValues(alpha: 0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    message.text,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isUser ? AppColors.white : AppColors.textPrimary,
                      height: 1.5,
                    ),
                  ),
                )
                .animate()
                .fadeIn(duration: 250.ms)
                .slideX(begin: isUser ? 0.15 : -0.15, curve: Curves.easeOut),
      ),
    );
  }
}
