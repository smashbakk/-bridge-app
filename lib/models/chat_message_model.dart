/// Who authored a [ChatMessage].
enum ChatSender { user, ai }

/// A single message within a therapeutic chat session.
class ChatMessage {
  final String id;
  final String text;
  final ChatSender sender;
  final DateTime timestamp;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.sender,
    required this.timestamp,
  });
}
