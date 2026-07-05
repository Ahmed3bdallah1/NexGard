class SendSupportMessageInput {
  const SendSupportMessageInput({
    required this.conversationId,
    required this.message,
  });

  final String conversationId;
  final String message;

  Map<String, dynamic> toBody() => {
        'message': message,
      };
}
