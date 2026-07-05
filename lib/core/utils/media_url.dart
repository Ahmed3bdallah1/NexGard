import '../../../../config/api_path.dart';

String? resolveMediaUrl(String? path) {
  if (path == null || path.trim().isEmpty) return null;
  final trimmed = path.trim();
  if (trimmed.startsWith('http')) return trimmed;
  if (trimmed.startsWith('/')) return '${ApiPath.uploadPath}$trimmed';
  return '${ApiPath.uploadPath}/$trimmed';
}
