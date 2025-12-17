part of 'admin_product_bloc.dart';

class AdminProductState {
  final ApiState<String> createProductResponse;
  final List<UploadedImageData> uploadedImages;
  final Map<int, ImageUploadStatus> uploadingImages; // Track upload status per image index
  final ApiState<AdminProductEntityDataWrapper> adminProductList;

  AdminProductState({
    required this.createProductResponse,
    required this.uploadedImages,
    required this.uploadingImages,
    required this.adminProductList,
  });

  AdminProductState copyWith({
    ApiState<String>? createProductResponse,
    List<UploadedImageData>? uploadedImages,
    Map<int, ImageUploadStatus>? uploadingImages,
    ApiState<AdminProductEntityDataWrapper>? adminProductList,
  }) {
    return AdminProductState(
      createProductResponse: createProductResponse ?? this.createProductResponse,
      uploadedImages: uploadedImages ?? this.uploadedImages,
      uploadingImages: uploadingImages ?? this.uploadingImages,
      adminProductList: adminProductList ?? this.adminProductList,
    );
  }
}