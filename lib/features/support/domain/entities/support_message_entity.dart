class SupportMessageEntity {
  const SupportMessageEntity({
    required this.id,
    required this.conversationId,
    this.userId,
    this.adminUserId,
    required this.message,
    this.attachment,
    required this.isInternal,
    required this.createdAt,
  });

  final String id;
  final String conversationId;
  final String? userId;
  final String? adminUserId;
  final String message;
  final String? attachment;
  final bool isInternal;
  final String createdAt;

  bool get isFromSupport =>
      adminUserId != null && adminUserId!.trim().isNotEmpty;

  factory SupportMessageEntity.fromJson(Map<String, dynamic> json) {
    return SupportMessageEntity(
      id: json['id']?.toString() ?? '',
      conversationId: json['conversationId']?.toString() ?? '',
      userId: json['userId']?.toString(),
      adminUserId: json['adminUserId']?.toString(),
      message: json['message']?.toString() ?? '',
      attachment: json['attachment']?.toString(),
      isInternal: json['isInternal'] == true,
      createdAt: json['createdAt']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'conversationId': conversationId,
        'userId': userId,
        'adminUserId': adminUserId,
        'message': message,
        'attachment': attachment,
        'isInternal': isInternal,
        'createdAt': createdAt,
      };
}
