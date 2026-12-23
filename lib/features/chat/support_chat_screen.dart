import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/cibo_text_field.dart';
import '../../core/widgets/expedition_image.dart';
import '../../data/mock/mock_data.dart';
import '../../data/models/chat_message.dart';

class SupportChatScreen extends StatefulWidget {
  const SupportChatScreen({super.key});

  @override
  State<SupportChatScreen> createState() => _SupportChatScreenState();
}

class _SupportChatScreenState extends State<SupportChatScreen> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
      );
    });
  }

  void _send() {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;
    _inputController.clear();
    AppScope.of(context).sendChatMessage(text);
    _scrollToBottom();
  }

  void _showGearTagPicker() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.canvas,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Tag Gear in Chat', style: AppTextStyles.display(18)),
              const SizedBox(height: 10),
              ...MockData.gearItems.take(4).map(
                    (g) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: ExpeditionImage(
                        assetPath: g.imageAsset,
                        width: 44,
                        height: 44,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      title: Text(
                        g.name,
                        style: AppTextStyles.body(14, weight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        '${g.weightLabel} · ${g.formattedRentPrice}',
                        style: AppTextStyles.body(12, color: AppColors.textMuted),
                      ),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        AppScope.of(context).sendChatMessage(
                          'Can we confirm availability for ${g.name} (${g.formattedRentPrice})?',
                        );
                        _scrollToBottom();
                      },
                    ),
                  ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final messages = state.messages;

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(bottom: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  CiboBackButton(
                    backgroundColor: AppColors.canvas,
                    onTap: state.returnFromChat,
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.obsidian,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        'CS',
                        style: AppTextStyles.display(
                          14,
                          weight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CIBO Gear Specialist',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.display(
                            15,
                            weight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.onlineGreen,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'Online · Bandung',
                              style: AppTextStyles.body(
                                11.5,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.forestOliveSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'TRAIL GUIDE',
                      style: AppTextStyles.label(
                        9.5,
                        weight: FontWeight.w700,
                        color: AppColors.forestOliveText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Messages
            Expanded(
              child: ListView(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                children: [
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'TODAY · EXPEDITION #CB-409',
                        style: AppTextStyles.label(
                          10,
                          weight: FontWeight.w600,
                          color: AppColors.textSecondary,
                          letterSpacing: 0.7,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...messages.map((msg) => _ChatBubble(message: msg)),
                ],
              ),
            ),
            // Input bar
            Container(
              margin: const EdgeInsets.fromLTRB(14, 6, 14, 12),
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  _ComposerIcon(
                    icon: Icons.camera_alt_outlined,
                    onTap: () {
                      state.sendChatMessage(
                        'Shared campsite check photo from trailhead.',
                        imageAsset: 'assets/images/basecamp_ranca.png',
                        metaLabel: 'FIELD CHECK · LIVE SNAP',
                      );
                      _scrollToBottom();
                    },
                  ),
                  const SizedBox(width: 6),
                  _ComposerIcon(
                    icon: Icons.local_offer_outlined,
                    onTap: _showGearTagPicker,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _inputController,
                      onSubmitted: (_) => _send(),
                      style: AppTextStyles.body(14),
                      decoration: InputDecoration(
                        hintText: 'Message or tag gear...',
                        hintStyle: AppTextStyles.body(
                          14,
                          color: AppColors.textMuted,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  InkWell(
                    onTap: _send,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppColors.primaryOrange,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ComposerIcon extends StatelessWidget {
  const _ComposerIcon({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.canvas,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 19, color: AppColors.textPrimary),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final isUser = message.sender == MessageSender.user;
    final maxWidth = MediaQuery.of(context).size.width * 0.78;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment:
            isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(maxWidth: maxWidth),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isUser ? AppColors.chatOutgoing : AppColors.chatIncoming,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(18),
                topRight: const Radius.circular(18),
                bottomLeft: Radius.circular(isUser ? 18 : 6),
                bottomRight: Radius.circular(isUser ? 6 : 18),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (message.imageAsset != null) ...[
                  ExpeditionImage(
                    assetPath: message.imageAsset!,
                    width: double.infinity,
                    height: 150,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  const SizedBox(height: 10),
                ],
                Text(
                  message.text,
                  style: AppTextStyles.body(
                    13.8,
                    color: isUser ? Colors.white : AppColors.textPrimary,
                    height: 1.4,
                  ),
                ),
                if (message.metaLabel != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    message.metaLabel!,
                    style: AppTextStyles.label(
                      9.5,
                      weight: FontWeight.w600,
                      color: isUser
                          ? Colors.white70
                          : AppColors.textSecondary,
                      letterSpacing: 0.6,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              isUser && message.isRead
                  ? '${message.timeLabel} · Read'
                  : message.timeLabel,
              style: AppTextStyles.body(
                11,
                color: AppColors.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
