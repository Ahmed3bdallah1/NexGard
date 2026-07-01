class FetchRewardsParams {
  const FetchRewardsParams({
    this.page = 1,
    this.limit = 20,
  });

  final int page;
  final int limit;
}
