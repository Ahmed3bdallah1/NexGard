class PointsTransactionEntity {
  const PointsTransactionEntity({
    required this.id,
    required this.type,
    required this.points,
    required this.balanceBefore,
    required this.balanceAfter,
    this.description,
    this.reason,
    this.expiresAt,
    required this.createdAt,
  });

  final String id;
  final String type;
  final int points;
  final int balanceBefore;
  final int balanceAfter;
  final String? description;
  final String? reason;
  final String? expiresAt;
  final String createdAt;

  String get normalizedType => type.trim().toUpperCase();

  bool get isEarn => normalizedType == 'EARN';

  bool get isRedeem => normalizedType == 'REDEEM';

  bool get isPositive => points >= 0;

  String get displayTypeLabel {
    switch (normalizedType) {
      case 'EARN':
        return 'Points Earned';
      case 'REDEEM':
        return 'Redeemed';
      case 'REFUND':
        return 'Refunded';
      case 'EXPIRE':
        return 'Expired';
      case 'ADJUSTMENT':
        return 'Adjustment';
      default:
        if (type.trim().isEmpty) return '';
        final lower = type.trim().toLowerCase();
        return lower[0].toUpperCase() + lower.substring(1);
    }
  }

  String get displayDescription {
    final text = description?.trim();
    if (text != null && text.isNotEmpty) return text;
    return displayTypeLabel;
  }

  String get displayPointsPrefix => isPositive ? '+' : '';

  factory PointsTransactionEntity.fromJson(Map<String, dynamic> json) {
    return PointsTransactionEntity(
      id: json['id']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      points: _parseInt(json['points']) ?? 0,
      balanceBefore: _parseInt(json['balanceBefore']) ?? 0,
      balanceAfter: _parseInt(json['balanceAfter']) ?? 0,
      description: json['description']?.toString(),
      reason: json['reason']?.toString(),
      expiresAt: json['expiresAt']?.toString(),
      createdAt: json['createdAt']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'points': points,
        'balanceBefore': balanceBefore,
        'balanceAfter': balanceAfter,
        'description': description,
        'reason': reason,
        'expiresAt': expiresAt,
        'createdAt': createdAt,
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
