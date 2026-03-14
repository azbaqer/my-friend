class ChatMessage {
  final String id;
  final String text;
  final bool isMe;
  final DateTime createdAt;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.isMe,
    required this.createdAt,
  });

  ChatMessage copyWith({
    String? id,
    String? text,
    bool? isMe,
    DateTime? createdAt,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      text: text ?? this.text,
      isMe: isMe ?? this.isMe,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
