import 'package:dartz/dartz.dart';
import 'package:ecomm/config/constants.dart';
import 'package:ecomm/features/base/data/datasource/base_remote_data_source.dart';
import 'package:ecomm/modules/admin/features/product/data/model/admin_product_model.dart';
import 'package:ecomm/utils/api/api_error.dart';
import 'package:ecomm/utils/api/api_result.dart';
import 'package:ecomm/utils/network/network_api_service.dart';
import '../model/product_s3_upload_url_model.dart';

class AdminProductRemoteDataSource extends BaseRemoteDataSource {
  final NetworkServicesApi _api;

  AdminProductRemoteDataSource({ NetworkServicesApi? api}) : _api = api ?? NetworkServicesApi();


  Future<Either<Result<ProductS3UploadUrlModel>, ApiError>>getUploadUrls(Map<String,dynamic> data) async {
      return execute<ProductS3UploadUrlModel>(
          apiCall: () => _api.postApi("${AppUrl.baseUrl}/admin/product/upload-urls", data),
          onSuccess: (res) {
        final result = ProductS3UploadUrlModel.fromJson(res);
        return result;
      },
        operationName: "AdminProductRemoteDataSource - addProduct"
      );
  }

  Future<Either<Result<String>, ApiError>>createProduct(Map<String,dynamic> data){
    return execute(apiCall: () => _api.postApi("${AppUrl.baseUrl}/admin/product/", data),
      onSuccess: (res) {
        final result = res['statusCode'];
        if(result == 201)
          {
            return result;
          }
        else
          {
            return "Error while creating product";
          }
      },
        operationName: "AdminProductRemoteDataSource - createProduct"
    );
  }


  Future<Either<Result<AdminProductModelDataWrapper>, ApiError>> getProducts(Map<String, dynamic> data) {

    return execute(
      apiCall: () => _api.getApi(
        "${AppUrl.baseUrl}/admin/product/",
        queryParameters: data,
      ),
      onSuccess: (data) {
        final result = AdminProductModelDataWrapper.fromJson(data);
        return result;
      },
    );
  }

}