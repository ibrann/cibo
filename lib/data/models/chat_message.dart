enum MessageSender { specialist, user }

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.sender,
    required this.text,
    required this.timeLabel,
    this.imageAsset,
    this.metaLabel,
    this.isRead = false,
  });

  final String id;
  final MessageSender sender;
  final String text;
  final String timeLabel;
  final String? imageAsset;
  final String? metaLabel;
  final bool isRead;
}
