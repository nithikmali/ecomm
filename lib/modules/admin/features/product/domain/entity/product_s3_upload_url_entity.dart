
import 'package:ecomm/modules/admin/features/product/data/model/product_s3_upload_url_model.dart';
import 'package:equatable/equatable.dart';
class ProductS3UploadUrlEntity extends Equatable{
  final List<S3UrlEntity> data;
  final int statusCode;
  final String message;
  final bool success;

  const ProductS3UploadUrlEntity({required this.data, required this.statusCode, required this.message, required this.success});

  @override
  // TODO: implement props
  List<Object?> get props => [
    data,
    statusCode,
    message,
    success,
  ];
}


class S3UrlEntity extends Equatable{
  final String key;
  final String uploadUrl;
  final String publicUrl;

  const S3UrlEntity({required this.key, required this.uploadUrl, required this.publicUrl});

  @override
  // TODO: implement props
  List<Object?> get props => [
    key,
    uploadUrl,
    publicUrl,
  ];
}


extension S3UrlModelx on S3UrlModel{
  S3UrlEntity toEntity() {
    return S3UrlEntity(key: key, uploadUrl: uploadUrl, publicUrl: publicUrl);
  }
}

extension ProductS3UploadUrlModelx on ProductS3UploadUrlModel{
  ProductS3UploadUrlEntity toEntity() {
    return ProductS3UploadUrlEntity(data: data.map((i) => i.toEntity()).toList(), statusCode: statusCode, message: message, success: success);
  }
}