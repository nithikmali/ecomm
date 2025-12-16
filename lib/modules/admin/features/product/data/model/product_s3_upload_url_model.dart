import 'package:ecomm/utils/helpers/customJsonParser.dart';

class ProductS3UploadUrlModel {
  final int statusCode;
final  List<S3UrlModel> data;
final String message;
final bool success;

  ProductS3UploadUrlModel({required this.statusCode, required this.data, required this.message, required this.success});

  factory ProductS3UploadUrlModel.fromJson(Map<String,dynamic> json) {

    return ProductS3UploadUrlModel(

      statusCode: json.parse<int>('statusCode') ?? 0,
      data: json.parseListOf('data', (i) => S3UrlModel.fromJson(i)) ?? [],
        message: json.parse<String>('message') ?? '',
        success: json.parse<bool>('success') ?? false
    );

}
}

class S3UrlModel {

  final String key;
  final String uploadUrl;
  final String publicUrl;

  S3UrlModel({required this.key, required this.uploadUrl, required this.publicUrl});

  factory S3UrlModel.fromJson(Map<String,dynamic> json) {
    return S3UrlModel(
      key: json.parse<String>('key') ?? '',
      uploadUrl: json.parse<String>('uploadUrl') ?? '',
      publicUrl: json.parse<String>('publicUrl') ??  '',

    );
  }
}