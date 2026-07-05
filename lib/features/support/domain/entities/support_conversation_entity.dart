class SupportConversationEntity {
  const SupportConversationEntity({
    required this.id,
    required this.userId,
    this.assignedToAdminId,
    required this.status,
    this.lastMessageAt,
    required this.createdAt,
    required this.updatedAt,
    this.closedAt,
  });

  final String id;
  final String userId;
  final String? assignedToAdminId;
  final String status;
  final String? lastMessageAt;
  final String createdAt;
  final String updatedAt;
  final String? closedAt;

  String get normalizedStatus => status.trim().toUpperCase();

  bool get isClosed => normalizedStatus == 'CLOSED';

  bool get isOpen => normalizedStatus == 'OPEN';

  bool get isPending => normalizedStatus == 'PENDING';

  String get displayStatusLabel {
    switch (normalizedStatus) {
      case 'OPEN':
        return 'Open';
      case 'PENDING':
        return 'Pending';
      case 'CLOSED':
        return 'Closed';
      default:
        if (status.trim().isEmpty) return '';
        final lower = status.trim().toLowerCase();
        return lower[0].toUpperCase() + lower.substring(1);
    }
  }

  static bool isClosedStatus(String? status) =>
      (status ?? '').trim().toUpperCase() == 'CLOSED';

  factory SupportConversationEntity.fromJson(Map<String, dynamic> json) {
    return SupportConversationEntity(
      id: json['id']?.toString() ?? '',
      userId: json['userId']?.toString() ?? '',
      assignedToAdminId: json['assignedToAdminId']?.toString(),
      status: json['status']?.toString() ?? '',
      lastMessageAt: json['lastMessageAt']?.toString(),
      createdAt: json['createdAt']?.toString() ?? '',
      updatedAt: json['updatedAt']?.toString() ?? '',
      closedAt: json['closedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'assignedToAdminId': assignedToAdminId,
        'status': status,
        'lastMessageAt': lastMessageAt,
        'createdAt': createdAt,
        'updatedAt': updatedAt,
        'closedAt': closedAt,
      };
}
