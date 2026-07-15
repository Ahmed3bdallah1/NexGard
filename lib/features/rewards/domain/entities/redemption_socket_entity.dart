import 'redemption_socket_event_entity.dart';

class RedemptionSocketEntity {
  const RedemptionSocketEntity({
    required this.enabled,
    required this.emitted,
    this.events = const [],
  });

  final bool enabled;
  final bool emitted;
  final List<RedemptionSocketEventEntity> events;

  factory RedemptionSocketEntity.fromJson(Map<String, dynamic> json) {
    return RedemptionSocketEntity(
      enabled: json['enabled'] == true,
      emitted: json['emitted'] == true,
      events: (json['events'] as List? ?? [])
          .map(
            (e) => RedemptionSocketEventEntity.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'enabled': enabled,
        'emitted': emitted,
        'events': events.map((e) => e.toJson()).toList(),
      };
}
