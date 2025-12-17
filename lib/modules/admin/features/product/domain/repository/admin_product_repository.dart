import 'package:dartz/dartz.dart';
import 'package:ecomm/modules/admin/features/product/domain/entity/admin_product_entity.dart';
import 'package:ecomm/modules/admin/features/product/domain/entity/product_s3_upload_url_entity.dart';
import 'package:ecomm/utils/api/api_error.dart';
import 'package:ecomm/utils/api/api_result.dart';

abstract class AdminProductRepository {


  Future<Either<Result<ProductS3UploadUrlEntity>,ApiError>>getUploadUrl(Map<String,dynamic> data);
  Future<Either<Result<String>,ApiError>>createProduct(Map<String,dynamic> data);
  Future<Either<Result<AdminProductEntityDataWrapper>, ApiError>>getProducts(Map<String,dynamic> data);
}

