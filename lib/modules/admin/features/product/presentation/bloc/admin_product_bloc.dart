import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'package:ecomm/modules/admin/features/product/domain/entity/admin_product_entity.dart';
import 'package:ecomm/modules/admin/features/product/domain/usecases/admin_product_use_cases.dart';
import 'package:ecomm/services/session_manager.dart';
import 'package:ecomm/utils/bloc/api_state.dart';
import 'package:ecomm/utils/helpers/helpers.dart';
import 'package:ecomm/utils/network/network_api_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mime/mime.dart';

part 'admin_product_event.dart';
part 'admin_product_state.dart';

class AdminProductBloc extends Bloc<AdminProductEvent, AdminProductState> {
  final NetworkServicesApi api;
  final AdminProductUseCases adminProductUseCases;
  final SessionManager sessionManager;

  AdminProductBloc({
    required this.adminProductUseCases,
    required this.sessionManager,
    required this.api
  }) : super(AdminProductState(
    createProductResponse: ApiState.initial(),
    uploadedImages: [],
    uploadingImages: {}, adminProductList: ApiState.initial(),
  )) {
    on<UploadProductImages>(_uploadProductImages);
    on<CreateProductByAdmin>(_createProduct);
    on<RemoveUploadedImage>(_removeUploadedImage);
    on<GetProductsByAdmin>(_onGetProductsByAdmin);
  }

  /// Upload images to S3 immediately when selected
  Future<void> _uploadProductImages(
      UploadProductImages event,
      Emitter<AdminProductState> emit,
      ) async {
    try {
      // Mark all new images as uploading
      final Map<int, ImageUploadStatus> uploadingImages = Map.from(state.uploadingImages);

      for (int i = 0; i < event.images.length; i++) {
        final index = state.uploadedImages.length + i;
        uploadingImages[index] = ImageUploadStatus.uploading;
      }

      emit(state.copyWith(uploadingImages: uploadingImages));

      // Generate filenames
      final files = event.images.asMap().entries.map((entry) {
        final index = state.uploadedImages.length + entry.key + 1;
        final imageBytes = entry.value;
        final mimeType = lookupMimeType('', headerBytes: imageBytes) ?? 'image/jpeg';
        final extension = mimeType.split('/').last;

        return {
          "filename": "${event.productName.replaceAll(' ', '-').toLowerCase()}-$index.$extension",
          "contentType": mimeType,
        };
      }).toList();

      final data = {"files": files};

      // Get pre-signed URLs
      final result = await adminProductUseCases.adminProductGenerateS3SignedUrlUseCase.call(data);

      result.fold(
            (success) async {
          final data = success.data;
          if (data == null || data.data.isEmpty) {
            throw Exception('Failed to generate upload URLs');
          }

          // Upload each image to S3
          List<UploadedImageData> newUploadedImages = List.from(state.uploadedImages);

          for (int i = 0; i < event.images.length; i++) {
            final index = state.uploadedImages.length + i;

            try {
              final uploadData = data.data[i];
              final imageBytes = event.images[i];

              createLog('[UPLOAD] Starting upload for image $index to ${uploadData.uploadUrl}');

              // Upload to S3 using pre-signed URL
              final uploadResponse = await api.uploadToS3(
                uploadUrl: uploadData.uploadUrl,
                bytes: imageBytes,
                contentType: files[i]['contentType'] as String?,
              );

              if (uploadResponse.statusCode == 200) {
                createLog('[UPLOAD] Successfully uploaded image $index');

                // Successfully uploaded
                newUploadedImages.add(UploadedImageData(
                  publicUrl: uploadData.publicUrl,
                  key: uploadData.key,
                  bytes: imageBytes,
                ));

                uploadingImages[index] = ImageUploadStatus.success;
              } else {
                uploadingImages[index] = ImageUploadStatus.failed;
                createLog('[UPLOAD] Failed to upload image $index: ${uploadResponse.statusCode}');
              }
            } catch (e) {
              uploadingImages[index] = ImageUploadStatus.failed;
              createLog('[UPLOAD] Error uploading image $index: $e');
            }
          }

          emit(state.copyWith(
            uploadedImages: newUploadedImages,
            uploadingImages: uploadingImages,
          ));
        },
            (error) {
          createLog('[UPLOAD] Failed to get signed URLs: ${error.message}');

          // Mark all as failed
          final Map<int, ImageUploadStatus> failedImages = {};
          for (int i = 0; i < event.images.length; i++) {
            final index = state.uploadedImages.length + i;
            failedImages[index] = ImageUploadStatus.failed;
          }

          emit(state.copyWith(uploadingImages: failedImages));
        },
      );

      // Clear uploading statuses after a delay
      await Future.delayed(const Duration(seconds: 2));
      emit(state.copyWith(uploadingImages: {}));

    } catch (e) {
      createLog("AdminProductBloc - Error while _uploadProductImages ${e.toString()}");

      // Mark all as failed
      final Map<int, ImageUploadStatus> failedImages = {};
      for (int i = 0; i < event.images.length; i++) {
        final index = state.uploadedImages.length + i;
        failedImages[index] = ImageUploadStatus.failed;
      }

      emit(state.copyWith(uploadingImages: failedImages));

      // Clear after delay
      await Future.delayed(const Duration(seconds: 2));
      emit(state.copyWith(uploadingImages: {}));
    }
  }
  /// Remove an uploaded image
  Future<void> _removeUploadedImage(
      RemoveUploadedImage event,
      Emitter<AdminProductState> emit,
      ) async {
    try {
      final updatedImages = List<UploadedImageData>.from(state.uploadedImages);
      updatedImages.removeAt(event.index);

      emit(state.copyWith(uploadedImages: updatedImages));

      // TODO: Optionally delete from S3
      // await adminProductUseCases.deleteS3FileUseCase.call(imageKey);

    } catch (e) {
      createLog("AdminProductBloc - Error while _removeUploadedImage ${e.toString()}");
    }
  }

  /// Create product with already uploaded images
  Future<void> _createProduct(CreateProductByAdmin event, Emitter<AdminProductState> emit,) async {
    try {
      emit(state.copyWith(createProductResponse: ApiState.loading()));

      // Extract image URLs from uploaded images
      final imageUrls = state.uploadedImages.map((img) => img.publicUrl).toList();

      final productData = {
        "name": event.productName,
        "description": event.description,
        "price": event.price,
        "categoryId": event.categoryId,
        "stock": event.stock,
        "sku": event.sku,
        "images": imageUrls,
        "isActive": event.isActive,
      };

      final result = await adminProductUseCases.adminProductCreateProductUseCase.call(productData);

      result.fold(
              (success){
                emit(state.copyWith(
                  createProductResponse: ApiState.success(success.data ?? ''),
                  uploadedImages: [], // Clear uploaded images after success
                ));
              },
              (error){
                emit(state.copyWith(
                  createProductResponse: ApiState.error(error.message),
                  uploadedImages: [], // Clear uploaded images after success
                ));
              });


    } catch (e) {
      createLog("AdminProductBloc - Error while _createProduct ${e.toString()}");
      emit(state.copyWith(
        createProductResponse: ApiState.error(e.toString()),
      ));
    }
  }

  Future<void> _onGetProductsByAdmin(GetProductsByAdmin event, Emitter<AdminProductState> emit) async {
    try{
      emit(state.copyWith(adminProductList: ApiState.initial()));

      final data = {
        "limit" : event.limit,
        "page" : event.page
      };
      final result = await adminProductUseCases.adminGetProductsUseCase.call(data);
      result.fold(
              (success){
                emit(state.copyWith(adminProductList: ApiState.success(success.data!)));
              },
              (error){
                emit(state.copyWith(
                  adminProductList: ApiState.error(error.message),
                ));
              }
              );

    } catch(e) {
      createLog("AdminProductBloc - Error while _onGetProductsByAdmin ${e.toString()}");
      emit(state.copyWith(
        createProductResponse: ApiState.error(e.toString()),
      ));
    }
  }
}

/// Helper class to store uploaded image data
class UploadedImageData {
  final String publicUrl;
  final String key;
  final Uint8List bytes;

  UploadedImageData({
    required this.publicUrl,
    required this.key,
    required this.bytes,
  });
}

/// Upload status for each image
enum ImageUploadStatus {
  uploading,
  success,
  failed,
}