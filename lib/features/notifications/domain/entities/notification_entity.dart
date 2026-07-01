class NotificationEntity {
  final String id;
  final String title;
  final String body;
  final String? type;
  final bool isRead;
  final DateTime? readAt;
  final DateTime? createdAt;
  final Map<String, dynamic>? meta;

  NotificationEntity({
    required this.id,
    required this.title,
    required this.body,
    this.type,
    required this.isRead,
    this.readAt,
    this.createdAt,
    this.meta,
  });

  factory NotificationEntity.fromJson(Map<String, dynamic> json) {
    final rawMeta = json['meta'] ?? json['metadata'];
    return NotificationEntity(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      body: json['body']?.toString() ?? '',
      type: json['type']?.toString(),
      isRead: json['isRead'] == true,
      readAt: json['readAt'] == null
          ? null
          : DateTime.tryParse(json['readAt'].toString()),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.tryParse(json['createdAt'].toString()),
      meta: rawMeta is Map ? Map<String, dynamic>.from(rawMeta) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
        'type': type,
        'isRead': isRead,
        'readAt': readAt?.toIso8601String(),
        'createdAt': createdAt?.toIso8601String(),
        'meta': meta,
      };
}
