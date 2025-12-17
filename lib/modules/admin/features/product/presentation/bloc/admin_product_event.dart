part of 'admin_product_bloc.dart';

abstract class AdminProductEvent {}

/// Upload images immediately when selected
class UploadProductImages extends AdminProductEvent {
  final String productName;
  final List<Uint8List> images;

  UploadProductImages({
    required this.images,
    required this.productName,
  });
}

/// Remove an uploaded image
class RemoveUploadedImage extends AdminProductEvent {
  final int index;

  RemoveUploadedImage({required this.index});
}

/// Create product with already uploaded images
class CreateProductByAdmin extends AdminProductEvent {
  final String productName;
  final String description;
  final double price;
  final String categoryId;
  final int stock;
  final String sku;
  final bool isActive;

  CreateProductByAdmin({
    required this.productName,
    required this.description,
    required this.price,
    required this.categoryId,
    required this.stock,
    required this.sku,
    required this.isActive,
  });
}

class GetProductsByAdmin extends AdminProductEvent {
  final int limit;
  final int page;

  GetProductsByAdmin(this.limit, this.page);
}