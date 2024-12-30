class ChatEntity {
  final String id;
  final String userId1;
  final String userId2;
  final DateTime createdAt;

  ChatEntity({
    required this.id,
    required this.userId1,
    required this.userId2,
    required this.createdAt,
  });
}