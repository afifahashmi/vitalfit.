import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../controllers/health_chat_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../data/remote/gemini_api.dart';
import '../../models/health_chat_message_model.dart';
import '../../models/user_model.dart';

class HealthAssistantScreen extends StatefulWidget {
  const HealthAssistantScreen({super.key, required this.profile});

  final UserModel profile;

  @override
  State<HealthAssistantScreen> createState() => _HealthAssistantScreenState();
}

class _HealthAssistantScreenState extends State<HealthAssistantScreen> {
  final _messageController = TextEditingController();
  final _chatController = HealthChatController();

  UserProfileType get _profileType =>
      widget.profile.profileType ?? UserProfileType.adultMale;

  Color get _accentColor {
    return switch (_profileType) {
      UserProfileType.senior => const Color(0xFF6A5AE0),
      UserProfileType.adultFemale => const Color(0xFFE91E8C),
      UserProfileType.adultMale => const Color(0xFF11998E),
    };
  }

  String get _title {
    return switch (_profileType) {
      UserProfileType.senior => 'Senior AI Assistant',
      UserProfileType.adultFemale => 'Female Wellness AI',
      UserProfileType.adultMale => 'Male Wellness AI',
    };
  }

  @override
  void initState() {
    super.initState();
    _chatController.addListener(_onChatChanged);
  }

  @override
  void dispose() {
    _chatController.removeListener(_onChatChanged);
    _chatController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _onChatChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _send([String? preset]) async {
    final user = FirebaseAuth.instance.currentUser;
    final message = (preset ?? _messageController.text).trim();
    if (user == null || message.isEmpty) return;

    _messageController.clear();

    final success = await _chatController.sendMessage(
      uid: user.uid,
      profileType: _profileType,
      message: message,
    );

    if (!mounted || success) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _chatController.errorMessage ?? 'Unable to send message.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
        title: Text(_title),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _PromptHeader(
              accentColor: _accentColor,
              profileType: _profileType,
              onPromptSelected: _send,
            ),
            Expanded(
              child: user == null
                  ? const Center(child: Text('Please log in to chat.'))
                  : StreamBuilder<List<HealthChatMessageModel>>(
                      stream: _chatController.watchMessages(user.uid),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        final messages =
                            snapshot.data ?? <HealthChatMessageModel>[];
                        if (messages.isEmpty) {
                          return const _EmptyChatState();
                        }

                        return ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                          itemCount: messages.length,
                          itemBuilder: (context, index) {
                            return _MessageBubble(
                              message: messages[index],
                              accentColor: _accentColor,
                            );
                          },
                        );
                      },
                    ),
            ),
            _MessageComposer(
              controller: _messageController,
              isSending: _chatController.isSending,
              accentColor: _accentColor,
              onSend: () => _send(),
            ),
          ],
        ),
      ),
    );
  }
}

class _PromptHeader extends StatelessWidget {
  const _PromptHeader({
    required this.accentColor,
    required this.profileType,
    required this.onPromptSelected,
  });

  final Color accentColor;
  final UserProfileType profileType;
  final ValueChanged<String> onPromptSelected;

  @override
  Widget build(BuildContext context) {
    final prompts = GeminiPromptTemplates.starterPrompts(profileType);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: accentColor.withValues(alpha: 0.12),
                child: Icon(Icons.auto_awesome_rounded, color: accentColor),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Ask VitalFit AI',
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: prompts.map((prompt) {
              return ActionChip(
                label: Text(prompt),
                onPressed: () => onPromptSelected(prompt),
                backgroundColor: accentColor.withValues(alpha: 0.1),
                labelStyle: TextStyle(color: accentColor),
                side: BorderSide.none,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message, required this.accentColor});

  final HealthChatMessageModel message;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final isUser = message.role == HealthChatRole.user;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 320),
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: isUser ? accentColor : AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(16),
          border: isUser ? null : Border.all(color: AppColors.divider),
        ),
        child: Text(
          message.content,
          style: TextStyle(
            color: isUser ? Colors.white : AppColors.textDark,
            fontSize: 14,
            height: 1.35,
          ),
        ),
      ),
    );
  }
}

class _EmptyChatState extends StatelessWidget {
  const _EmptyChatState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Choose a prompt or ask a health question to begin.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textMedium),
        ),
      ),
    );
  }
}

class _MessageComposer extends StatelessWidget {
  const _MessageComposer({
    required this.controller,
    required this.isSending,
    required this.accentColor,
    required this.onSend,
  });

  final TextEditingController controller;
  final bool isSending;
  final Color accentColor;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      color: AppColors.backgroundLight,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              minLines: 1,
              maxLines: 4,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => onSend(),
              decoration: InputDecoration(
                hintText: 'Message VitalFit AI',
                filled: true,
                fillColor: AppColors.surfaceLight,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          IconButton.filled(
            onPressed: isSending ? null : onSend,
            style: IconButton.styleFrom(backgroundColor: accentColor),
            icon: isSending
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.send_rounded),
          ),
        ],
      ),
    );
  }
}
