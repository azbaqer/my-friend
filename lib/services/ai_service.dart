class AiService {
  Future<String> sendMessage({
    required String friendId,
    required String friendName,
    required List<Map<String, String>> history,
    required String userMessage,
  }) async {
    final text = userMessage.toLowerCase();

    if (friendId == 'adam') {
      if (text.contains('hello') || text.contains('hi')) {
        return "Hey, I'm Adam. I'm here with you. What's on your mind today?";
      }
      return "I’m here with you. Tell me more, and I’ll stay with you through it.";
    } else {
      if (text.contains('hello') || text.contains('hi')) {
        return "Hi, I’m Eve. I’m here with you. Tell me what you’re feeling.";
      }
      return "I’m listening closely. Tell me more, and I’ll stay with you.";
    }
  }
}
