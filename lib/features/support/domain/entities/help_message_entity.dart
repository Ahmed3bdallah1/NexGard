enum HelpMessageSender { user, support }

class HelpMessageEntity {
  const HelpMessageEntity({
    required this.textKey,
    required this.timeKey,
    required this.sender,
    this.showReadReceipt = false,
  });

  final String textKey;
  final String timeKey;
  final HelpMessageSender sender;
  final bool showReadReceipt;

  Map<String, dynamic> toJson() => {
        'textKey': textKey,
        'timeKey': timeKey,
        'sender': sender.name,
        'showReadReceipt': showReadReceipt,
      };

  factory HelpMessageEntity.fromJson(Map<String, dynamic> json) {
    return HelpMessageEntity(
      textKey: json['textKey']?.toString() ?? '',
      timeKey: json['timeKey']?.toString() ?? '',
      sender: HelpMessageSender.values.firstWhere(
        (e) => e.name == json['sender'],
        orElse: () => HelpMessageSender.support,
      ),
      showReadReceipt: json['showReadReceipt'] == true,
    );
  }
}

const kHelpCenterDateKey = 'help_center_date_label';

const kHelpCenterMessages = [
  HelpMessageEntity(
    textKey: 'help_msg_user_question',
    timeKey: 'help_msg_time_1000',
    sender: HelpMessageSender.user,
    showReadReceipt: true,
  ),
  HelpMessageEntity(
    textKey: 'help_msg_support_available',
    timeKey: 'help_msg_time_1005',
    sender: HelpMessageSender.support,
  ),
  HelpMessageEntity(
    textKey: 'help_msg_support_details',
    timeKey: 'help_msg_time_1005',
    sender: HelpMessageSender.support,
  ),
];
