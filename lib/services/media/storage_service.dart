import 'dart:io';
import 'package:appwrite/appwrite.dart';
import '../appwrite/appwrite_service.dart';
import '../../core/constants/appwrite_config.dart';

class StorageService {
  Storage? _storage;

  Storage get storage {
    _storage ??= Storage(AppwriteService.client);
    return _storage!;
  }

  Future<String> uploadMedia({
    required File file,
    required String bucketId,
  }) async {
    try {
      final fileId = ID.unique();
      final result = await storage.createFile(
        bucketId: bucketId,
        fileId: fileId,
        file: InputFile.fromPath(
          path: file.path,
          filename: file.path.split('/').last,
        ),
      );
      return result.$id;
    } catch (e) {
      rethrow;
    }
  }

  String getFilePreviewUrl({
    required String bucketId,
    required String fileId,
    int? width,
    int? height,
  }) {
    return '${AppwriteConfig.endpoint}/storage/buckets/$bucketId/files/$fileId/preview'
        '${width != null ? '?width=$width' : ''}'
        '${height != null ? '&height=$height' : ''}';
  }

  String getFileViewUrl({
    required String bucketId,
    required String fileId,
  }) {
    return '${AppwriteConfig.endpoint}/storage/buckets/$bucketId/files/$fileId/view';
  }

  Future<void> deleteFile({
    required String bucketId,
    required String fileId,
  }) async {
    try {
      await storage.deleteFile(
        bucketId: bucketId,
        fileId: fileId,
      );
    } catch (e) {
      // ignore
    }
  }
}
