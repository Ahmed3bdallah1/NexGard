class FaqItemEntity {
  const FaqItemEntity({
    required this.questionKey,
    required this.answerKey,
  });

  final String questionKey;
  final String answerKey;

  Map<String, dynamic> toJson() => {
        'questionKey': questionKey,
        'answerKey': answerKey,
      };

  factory FaqItemEntity.fromJson(Map<String, dynamic> json) {
    return FaqItemEntity(
      questionKey: json['questionKey']?.toString() ?? '',
      answerKey: json['answerKey']?.toString() ?? '',
    );
  }
}

const kFaqItems = [
  FaqItemEntity(
    questionKey: 'faq_q_earn_points',
    answerKey: 'faq_a_earn_points',
  ),
  FaqItemEntity(
    questionKey: 'faq_q_redeem_rewards',
    answerKey: 'faq_a_redeem_rewards',
  ),
  FaqItemEntity(
    questionKey: 'faq_q_scan_products',
    answerKey: 'faq_a_scan_products',
  ),
  FaqItemEntity(
    questionKey: 'faq_q_points_expiry',
    answerKey: 'faq_a_points_expiry',
  ),
  FaqItemEntity(
    questionKey: 'faq_q_contact_support',
    answerKey: 'faq_a_contact_support',
  ),
];
