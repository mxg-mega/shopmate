import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'storage_service.g.dart';

class StorageService {
  final FirebaseStorage _storage;
  final ImagePicker _picker;

  StorageService({
    required FirebaseStorage storage,
    ImagePicker? picker,
  })  : _storage = storage,
        _picker = picker ?? ImagePicker();

  /// Uploads an image to Firebase Storage
  /// Returns the download URL of the uploaded image
  Future<String> uploadImage({
    required File imageFile,
    required String folder,
    String? fileName,
  }) async {
    final name = fileName ?? path.basename(imageFile.path);
    final ref = _storage.ref().child('$folder/$name');
    
    final uploadTask = ref.putFile(imageFile);
    final snapshot = await uploadTask;
    
    return await snapshot.ref.getDownloadURL();
  }

  /// Uploads multiple images to Firebase Storage
  /// Returns a list of download URLs
  Future<List<String>> uploadImages({
    required List<File> imageFiles,
    required String folder,
  }) async {
    final urls = <String>[];
    
    for (final imageFile in imageFiles) {
      final url = await uploadImage(
        imageFile: imageFile,
        folder: folder,
      );
      urls.add(url);
    }
    
    return urls;
  }

  /// Deletes an image from Firebase Storage
  Future<void> deleteImage(String imageUrl) async {
    try {
      final ref = _storage.refFromURL(imageUrl);
      await ref.delete();
    } catch (e) {
      throw Exception('Failed to delete image: $e');
    }
  }

  /// Deletes multiple images from Firebase Storage
  Future<void> deleteImages(List<String> imageUrls) async {
    for (final url in imageUrls) {
      try {
        await deleteImage(url);
      } catch (e) {
        // Continue with other images even if one fails
        print('Failed to delete image $url: $e');
      }
    }
  }

  /// Picks an image from the gallery
  Future<File?> pickImageFromGallery() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1920,
      maxHeight: 1920,
      imageQuality: 85,
    );
    
    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }

  /// Picks an image from the camera
  Future<File?> pickImageFromCamera() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1920,
      maxHeight: 1920,
      imageQuality: 85,
    );
    
    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }

  /// Picks multiple images from the gallery
  Future<List<File>> pickMultipleImages() async {
    final List<XFile> pickedFiles = await _picker.pickMultiImage(
      maxWidth: 1920,
      maxHeight: 1920,
      imageQuality: 85,
    );
    
    return pickedFiles.map((xFile) => File(xFile.path)).toList();
  }

  /// Gets the download URL for a given storage path
  Future<String> getImageUrl(String storagePath) async {
    final ref = _storage.ref(storagePath);
    return await ref.getDownloadURL();
  }
}

@riverpod
FirebaseStorage firebaseStorage(Ref ref) {
  return FirebaseStorage.instance;
}

@riverpod
StorageService storageService(Ref ref) {
  return StorageService(
    storage: ref.watch(firebaseStorageProvider),
  );
}
