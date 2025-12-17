
import 'package:dartz/dartz.dart';
import 'package:ecomm/modules/admin/features/product/domain/entity/admin_product_entity.dart';
import 'package:ecomm/modules/admin/features/product/domain/entity/product_s3_upload_url_entity.dart';
import 'package:ecomm/modules/admin/features/product/domain/repository/admin_product_repository.dart';
import 'package:ecomm/utils/api/api_error.dart';
import 'package:ecomm/utils/api/api_result.dart';
import 'package:ecomm/utils/helpers/helpers.dart';

import '../datasource/admin_product_remote_data_source.dart';

class AdminProductRepositoryImpl extends AdminProductRepository{
  final AdminProductRemoteDataSource adminProductRemoteDataSource;

  AdminProductRepositoryImpl({required this.adminProductRemoteDataSource});
  @override
  Future<Either<Result<String>, ApiError>> createProduct(Map<String, dynamic> data) async {
    try{
      final result = await adminProductRemoteDataSource.createProduct(data);
      return result.fold(
              (success){
                if(success.isSuccess){
                  return Left(Result.success(success.data));
                }
                else {
                  createLog("AdminProductRepositoryImpl - createProduct ${success.data}");
                  return Right(ApiError(message: "Error while creating product"));
                }
              },
              (error){
                createLog("AdminProductRepositoryImpl - createProduct ${error.message}");
                return  Right(ApiError(message: error.message));
              });
    } catch(e){
      createLog("AdminProductRepositoryImpl - createProduct ${e.toString()}");
      return Right(ApiError(message: e.toString()));
    }
  }

  @override
  Future<Either<Result<ProductS3UploadUrlEntity>, ApiError>> getUploadUrl(Map<String, dynamic> data) async {
    try{
      final result = await adminProductRemoteDataSource.getUploadUrls(data);
      return result.fold(
              (success){
            if(success.isSuccess){
              final data = success.data?.toEntity();
              return Left(Result.success(data));
            }
            else {
              createLog("AdminProductRepositoryImpl - getUploadUrl ${success.data}");
              return Right(ApiError(message: "Error while creating product"));
            }
          },
              (error){
            createLog("AdminProductRepositoryImpl - getUploadUrl ${error.message}");
            return  Right(ApiError(message: error.message));
          });
    } catch(e){
      createLog("AdminProductRepositoryImpl - getUploadUrl ${e.toString()}");
      return Right(ApiError(message: e.toString()));
    }
  }

  @override
  Future<Either<Result<AdminProductEntityDataWrapper>, ApiError>> getProducts(Map<String, dynamic> data) async {
    try{
      final result = await adminProductRemoteDataSource.getProducts(data);
      return result.fold(
              (success){
            if(success.isSuccess){
              final data = success.data?.toEntity();
              return Left(Result.success(data));
            }
            else {
              createLog("AdminProductRepositoryImpl - getProducts ${success.data}");
              return Right(ApiError(message: "Error while getting Products"));
            }
          },
              (error){
            createLog("AdminProductRepositoryImpl - getProducts ${error.message}");
            return  Right(ApiError(message: error.message));
          });
    } catch(e){
      createLog("AdminProductRepositoryImpl - getProducts ${e.toString()}");
      return Right(ApiError(message: e.toString()));
    }
  }

}