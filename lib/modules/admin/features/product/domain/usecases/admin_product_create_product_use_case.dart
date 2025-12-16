import 'package:dartz/dartz.dart';
import 'package:ecomm/modules/admin/features/product/data/repository/admin_product_repository_impl.dart';
import 'package:ecomm/utils/api/api_error.dart';
import 'package:ecomm/utils/api/api_result.dart';

class AdminProductCreateProductUseCase {
  final AdminProductRepositoryImpl adminProductRepositoryImpl;

  AdminProductCreateProductUseCase({required this.adminProductRepositoryImpl});

  Future<Either<Result<String>, ApiError>>call(Map<String,dynamic> data)async {
    return await adminProductRepositoryImpl.createProduct(data);
  }
}