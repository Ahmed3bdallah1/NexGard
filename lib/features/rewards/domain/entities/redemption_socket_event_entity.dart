class RedemptionSocketEventEntity {
  const RedemptionSocketEventEntity({
    required this.emitted,
    required this.event,
    this.room,
    required this.listeners,
    this.reason,
  });

  final bool emitted;
  final String event;
  final String? room;
  final int listeners;
  final String? reason;

  factory RedemptionSocketEventEntity.fromJson(Map<String, dynamic> json) {
    return RedemptionSocketEventEntity(
      emitted: json['emitted'] == true,
      event: json['event']?.toString() ?? '',
      room: json['room']?.toString(),
      listeners: _parseInt(json['listeners']) ?? 0,
      reason: json['reason']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'emitted': emitted,
        'event': event,
        'room': room,
        'listeners': listeners,
        'reason': reason,
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
