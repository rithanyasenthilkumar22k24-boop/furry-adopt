import 'firebase_config.dart';

class StorageException implements Exception {
  const StorageException(this.message);
  final String message;

  @override
  String toString() => message;
}

/// Firebase Storage service for dog images and user profile pictures.
class FirebaseStorageService {
  FirebaseStorageService._();
  static final FirebaseStorageService instance = FirebaseStorageService._();

  static const int maxFileSizeBytes = 5 * 1024 * 1024; // 5 MB
  static const Set<String> allowedExtensions = {'.jpg', '.jpeg', '.png', '.webp'};

  final Map<String, String> _uploadedUrls = {};

  void validateImage({required String fileName, required int byteLength}) {
    final lower = fileName.toLowerCase();
    final hasValidExt = allowedExtensions.any(lower.endsWith);
    if (!hasValidExt) {
      throw const StorageException('Only JPG, PNG, and WEBP images are allowed.');
    }
    if (byteLength <= 0 || byteLength > maxFileSizeBytes) {
      throw const StorageException('Image must be between 1 byte and 5 MB.');
    }
  }

  Future<String> uploadDogImage({
    required String dogId,
    required String fileName,
    required int byteLength,
  }) async {
    validateImage(fileName: fileName, byteLength: byteLength);
    final path = 'dogs/$dogId/${DateTime.now().millisecondsSinceEpoch}_$fileName';
    return _upload(path);
  }

  Future<String> uploadProfilePicture({
    required String userId,
    required String fileName,
    required int byteLength,
  }) async {
    validateImage(fileName: fileName, byteLength: byteLength);
    final path = 'users/$userId/${DateTime.now().millisecondsSinceEpoch}_$fileName';
    return _upload(path);
  }

  Future<String> _upload(String storagePath) async {
    if (FirebaseConfig.isConfigured) {
      // Delegate to FirebaseStorage.instance.ref(storagePath).putData(bytes)
    }
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final url = 'https://storage.local/${FirebaseConfig.projectId}/$storagePath';
    _uploadedUrls[storagePath] = url;
    return url;
  }

  String? getDownloadUrl(String storagePath) => _uploadedUrls[storagePath];
}
