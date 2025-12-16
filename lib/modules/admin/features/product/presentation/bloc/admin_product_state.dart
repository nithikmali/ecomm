part of 'admin_product_bloc.dart';

class AdminProductState {
  final ApiState<String> createProductResponse;
  final List<UploadedImageData> uploadedImages;
  final Map<int, ImageUploadStatus> uploadingImages; // Track upload status per image index

  AdminProductState({
    required this.createProductResponse,
    required this.uploadedImages,
    required this.uploadingImages,
  });

  AdminProductState copyWith({
    ApiState<String>? createProductResponse,
    List<UploadedImageData>? uploadedImages,
    Map<int, ImageUploadStatus>? uploadingImages,
  }) {
    return AdminProductState(
      createProductResponse: createProductResponse ?? this.createProductResponse,
      uploadedImages: uploadedImages ?? this.uploadedImages,
      uploadingImages: uploadingImages ?? this.uploadingImages,
    );
  }
}