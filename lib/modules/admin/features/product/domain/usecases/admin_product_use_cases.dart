import 'package:ecomm/modules/admin/features/product/domain/usecases/admin_get_products_use_case.dart';
import 'package:ecomm/modules/admin/features/product/domain/usecases/admin_product_create_product_use_case.dart';
import 'package:ecomm/modules/admin/features/product/domain/usecases/admin_product_generate_s3_signed_url_use_case.dart';

class AdminProductUseCases {
  final AdminProductGenerateS3SignedUrlUseCase adminProductGenerateS3SignedUrlUseCase;
  final AdminProductCreateProductUseCase adminProductCreateProductUseCase;
  final AdminGetProductsUseCase adminGetProductsUseCase;

  AdminProductUseCases({required this.adminProductGenerateS3SignedUrlUseCase, required this.adminProductCreateProductUseCase, required this.adminGetProductsUseCase});
}