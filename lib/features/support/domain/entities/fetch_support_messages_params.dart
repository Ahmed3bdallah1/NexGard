class FetchSupportMessagesParams {
  const FetchSupportMessagesParams({
    required this.conversationId,
    this.page = 1,
    this.limit = 50,
  });

  final String conversationId;
  final int page;
  final int limit;
}
