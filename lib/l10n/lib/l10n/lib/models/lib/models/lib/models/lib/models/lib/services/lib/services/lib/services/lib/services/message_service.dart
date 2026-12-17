
import '../models/message.dart';

class MessageService {
  final List<WeniMessage> _messages = [];

  List<WeniMessage> get allMessages =>
      List.unmodifiable(_messages);

  void sendMessage(WeniMessage message) {
    _messages.add(message);
  }

  List<WeniMessage> getConversation(
    String firstUserId,
    String secondUserId,
  ) {
    return _messages.where((message) {
      final direct = message.senderId == firstUserId &&
          message.receiverId == secondUserId;

      final reverse = message.senderId == secondUserId &&
          message.receiverId == firstUserId;

      return direct || reverse;
    }).toList()
      ..sort((a, b) => a.sentAt.compareTo(b.sentAt));
  }

  int unreadCount(String userId) {
    return _messages.where((message) {
      return message.receiverId == userId && !message.isRead;
    }).length;
  }

  void markConversationAsRead(
    String senderId,
    String receiverId,
  ) {
    for (var i = 0; i < _messages.length; i++) {
      final message = _messages[i];

      if (message.senderId == senderId &&
          message.receiverId == receiverId &&
          !message.isRead) {
        _messages[i] = WeniMessage(
          id: message.id,
          senderId: message.senderId,
          receiverId: message.receiverId,
          content: message.content,
          sentAt: message.sentAt,
          isRead: true,
        );
      }
    }
  }
}
