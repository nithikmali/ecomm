import 'package:dartz/dartz.dart';
import 'package:ecomm/modules/admin/features/product/data/repository/admin_product_repository_impl.dart';
import 'package:ecomm/modules/admin/features/product/domain/entity/product_s3_upload_url_entity.dart';
import 'package:ecomm/utils/api/api_error.dart';
import 'package:ecomm/utils/api/api_result.dart';

class AdminProductGenerateS3SignedUrlUseCase {
  final AdminProductRepositoryImpl adminProductRepositoryImpl;

  AdminProductGenerateS3SignedUrlUseCase({required this.adminProductRepositoryImpl});


  Future<Either<Result<ProductS3UploadUrlEntity>,ApiError>>call(Map<String,dynamic> data)async{
    return await adminProductRepositoryImpl.getUploadUrl(data);
  }
}