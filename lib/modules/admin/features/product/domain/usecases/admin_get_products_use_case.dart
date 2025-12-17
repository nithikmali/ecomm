
import 'package:dartz/dartz.dart';
import 'package:ecomm/modules/admin/features/product/data/repository/admin_product_repository_impl.dart';
import 'package:ecomm/modules/admin/features/product/domain/entity/admin_product_entity.dart';
import 'package:ecomm/utils/api/api_error.dart';
import 'package:ecomm/utils/api/api_result.dart';

class AdminGetProductsUseCase {
  final AdminProductRepositoryImpl adminProductRepositoryImpl;

  AdminGetProductsUseCase({required this.adminProductRepositoryImpl});

  Future<Either<Result<AdminProductEntityDataWrapper>, ApiError>>call(Map<String,dynamic> data ) async{
    return await adminProductRepositoryImpl.getProducts(data);
  }
}