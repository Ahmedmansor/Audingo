import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/core/network/dio/services/supabase_storage_bucket.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@injectable
class ImageUploadService {
  final SupabaseClient _supabaseClient;

  ImageUploadService(this._supabaseClient);

  /// Uploads a single image file to Supabase Storage and returns the public URL
  Result<String> uploadImage(File file, String fileName,
      {required SupabaseBucket bucket}) async {
    try {
      await _supabaseClient.storage
          .from(bucket.name)
          .upload(fileName, file, fileOptions: const FileOptions(upsert: true));

      // Generate public URL using bucket configuration
      final publicUrl = '${bucket.url}/$fileName';
      return Right(publicUrl);
    } catch (e) {
      return const Left(Failure.unknown);
    }
  }

  /// Uploads multiple images from XFile list (from image picker) and returns URLs
  Result<List<String>> uploadMultipleImagesFromXFile(
    List<XFile> images, {
    required SupabaseBucket bucket,
    required String Function(int index, String originalName) fileNameGenerator,
  }) async {
    try {
      if (images.isEmpty) {
        return const Right([]);
      }

      final List<String> uploadedUrls = [];

      for (int i = 0; i < images.length; i++) {
        final xFile = images[i];
        final file = File(xFile.path);
        final fileName = fileNameGenerator(i, xFile.name);

        final uploadResult = await uploadImage(file, fileName, bucket: bucket);

        if (uploadResult.isLeft()) {
          // If any upload fails, clean up already uploaded images
          await _cleanupUploadedImages(uploadedUrls, bucket);
          return uploadResult.fold(
              (l) => Left(l), (r) => const Left(Failure.unknown));
        }

        uploadResult.fold(
          (failure) => null, // Already handled above
          (url) => uploadedUrls.add(url),
        );
      }

      return Right(uploadedUrls);
    } catch (e) {
      return const Left(Failure.unknown);
    }
  }

  /// Uploads multiple images from File objects with custom naming
  Result<List<String>> uploadMultipleImages({
    required Map<String, File> images,
    required String userId,
    required SupabaseBucket bucket,
  }) async {
    try {
      final List<String> uploadedUrls = [];

      for (final entry in images.entries) {
        final fileName = '${userId}_${entry.key}.jpg';
        final uploadResult =
            await uploadImage(entry.value, fileName, bucket: bucket);

        if (uploadResult.isLeft()) {
          // Clean up already uploaded files
          await _deleteMultipleImages(
              uploadedUrls.map((url) => _extractFileName(url)).toList(),
              bucket);
          return uploadResult.fold(
              (l) => Left(l), (r) => const Left(Failure.unknown));
        }

        uploadResult.fold(
          (failure) => null, // Already handled above
          (url) => uploadedUrls.add(url),
        );
      }

      return Right(uploadedUrls);
    } catch (e) {
      return const Left(Failure.unknown);
    }
  }

  /// Deletes a single image from Supabase Storage
  Result<void> deleteImage(String fileName,
      {required SupabaseBucket bucket}) async {
    try {
      await _supabaseClient.storage.from(bucket.name).remove([fileName]);
      return const Right(null);
    } catch (e) {
      return const Left(Failure.unknown);
    }
  }

  /// Deletes multiple images from Supabase Storage
  Result<void> deleteMultipleImages(
    List<String> fileNames, {
    required SupabaseBucket bucket,
  }) async {
    try {
      if (fileNames.isNotEmpty) {
        await _supabaseClient.storage.from(bucket.name).remove(fileNames);
      }
      return const Right(null);
    } catch (e) {
      return const Left(Failure.unknown);
    }
  }

  /// Deletes images by their URLs (extracts filename from URL)
  Result<void> deleteImagesByUrls(
    List<String> imageUrls, {
    required SupabaseBucket bucket,
  }) async {
    try {
      if (imageUrls.isEmpty) {
        return const Right(null);
      }

      final fileNames = imageUrls.map((url) => _extractFileName(url)).toList();
      final deleteResult =
          await deleteMultipleImages(fileNames, bucket: bucket);
      return deleteResult;
    } catch (e) {
      return const Left(Failure.unknown);
    }
  }

  /// Generates a unique file name for uploads
  String generateUniqueFileName(
    String prefix,
    int index,
    String originalExtension, {
    String? userId,
  }) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final userIdSuffix = userId != null && userId.length >= 5
        ? userId.substring(userId.length - 5)
        : userId ?? 'anon';

    return '${prefix}_${index}_${timestamp}_$userIdSuffix$originalExtension';
  }

  /// Private method to extract filename from URL
  String _extractFileName(String url) {
    return url.split('/').last;
  }

  /// Private method to clean up uploaded images in case of failure
  Future<void> _cleanupUploadedImages(
      List<String> uploadedUrls, SupabaseBucket bucket) async {
    try {
      await deleteImagesByUrls(uploadedUrls, bucket: bucket);
    } catch (e) {
      // Ignore cleanup errors to avoid masking original error
    }
  }

  /// Private method to delete multiple images (for cleanup)
  Future<void> _deleteMultipleImages(
      List<String> fileNames, SupabaseBucket bucket) async {
    try {
      await deleteMultipleImages(fileNames, bucket: bucket);
    } catch (e) {
      // Ignore cleanup errors to avoid masking original error
    }
  }
}
