String timeAgoAr(DateTime? dateTime) {
  if (dateTime == null) return '';
  final diff = DateTime.now().difference(dateTime);
  if (diff.inSeconds < 60) return 'الآن';
  if (diff.inMinutes < 60) {
    return diff.inMinutes == 1 ? 'منذ دقيقة' : 'منذ ${diff.inMinutes} دقائق';
  }
  if (diff.inHours < 24) {
    return diff.inHours == 1 ? 'منذ ساعة' : 'منذ ${diff.inHours} ساعات';
  }
  if (diff.inDays < 7) {
    return diff.inDays == 1 ? 'منذ يوم' : 'منذ ${diff.inDays} أيام';
  }
  if (diff.inDays < 30) {
    final weeks = diff.inDays ~/ 7;
    return weeks == 1 ? 'منذ أسبوع' : 'منذ $weeks أسابيع';
  }
  return 'منذ ${diff.inDays ~/ 30} شهر';
}
