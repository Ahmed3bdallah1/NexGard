// import 'dart:io';
//
// import 'package:NexGard/main.dart';
// import 'package:path/path.dart' as p;
// import 'package:path_provider/path_provider.dart';
//
// import 'webservice/dio_helper.dart';
//
// class AttachmentFileService {
//   Future<Directory> _cacheDirectory() async {
//     final documents = await getApplicationDocumentsDirectory();
//     final dir = Directory(p.join(documents.path, 'attachment_cache'));
//     if (!await dir.exists()) {
//       await dir.create(recursive: true);
//     }
//     return dir;
//   }
//
//   String _extensionFromUrl(String url) {
//     final clean = url.split('?').first.toLowerCase();
//     if (clean.endsWith('.jpeg')) return '.jpeg';
//     if (clean.endsWith('.jpg')) return '.jpg';
//     if (clean.endsWith('.png')) return '.png';
//     if (clean.endsWith('.pdf')) return '.pdf';
//     if (clean.endsWith('.webp')) return '.webp';
//     if (clean.endsWith('.gif')) return '.gif';
//     return '';
//   }
//
//   String _buildCachePath(Directory dir, int id, String resolvedUrl) {
//     return p.join(dir.path, 'attachment_$id${_extensionFromUrl(resolvedUrl)}');
//   }
//
//   Future<String?> cachedPath({
//     required int attachmentId,
//     required String? fileUrl,
//   }) async {
//     if (fileUrl == null || fileUrl.isEmpty) return null;
//     final resolved = resolveAppointmentFileUrl(fileUrl);
//     if (resolved.isEmpty) return null;
//     final dir = await _cacheDirectory();
//     final path = _buildCachePath(dir, attachmentId, resolved);
//     if (File(path).existsSync()) return path;
//     return null;
//   }
//
//   Future<String> downloadAndCache({
//     required int attachmentId,
//     required String fileUrl,
//   }) async {
//     final resolved = resolveAppointmentFileUrl(fileUrl);
//     if (resolved.isEmpty) {
//       throw Exception('Invalid file url');
//     }
//     final dir = await _cacheDirectory();
//     final savePath = _buildCachePath(dir, attachmentId, resolved);
//     if (File(savePath).existsSync()) return savePath;
//
//     await getIt<ApiService>().downloadToFile(
//       url: resolved,
//       savePath: savePath,
//     );
//     return savePath;
//   }
// }
