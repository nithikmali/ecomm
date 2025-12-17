import 'package:ecomm/utils/helpers/customJsonParser.dart';

class AdminProductModelDataWrapper {
final int statusCode;
final String message;
final bool success;
final AdminProductModelData? data;

  AdminProductModelDataWrapper({required this.statusCode, required this.message, required this.success, required this.data});
  
  factory AdminProductModelDataWrapper.fromJson(Map<String, dynamic> json) {
    return AdminProductModelDataWrapper(
        statusCode: json.parse<int>('statusCode') ?? 0, 
        message: json.parse<String>('message') ?? '', 
        success:  json.parse<bool>('success') ?? false, 
        data: json.parseNested('data', (i) => AdminProductModelData.fromJson(i))
    );
  }
}

class AdminProductModelData {
  final List<AdminProductModel> products;
  final AdminProductPagination? pagination;

  AdminProductModelData({required this.products, required this.pagination});
  
  factory AdminProductModelData.fromJson(Map<String,dynamic> json){
    return AdminProductModelData(products: json.parseListOf('products', (i) => AdminProductModel.fromJson(i)) ?? [],
        pagination: json.parseNested('pagination', (i) => AdminProductPagination.fromJson(i))
    );

  }
}

class AdminProductModel {
  final int id;
  final String name;
  final String description;
  final double price;
  final double? salePrice;
  final int stock;
  final bool isActive;
  final int categoryId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<AdminProductImage> images;
  final AdminProductCategory? category;

  AdminProductModel({required this.id, required this.name, required this.description, required this.price, required this.salePrice, required this.stock, required this.isActive, required this.categoryId, required this.createdAt, required this.updatedAt, required this.images, required this.category});

  
  factory AdminProductModel.fromJson(Map<String,dynamic> json){
    return AdminProductModel(
        id: json.parse<int>('id') ?? 0,
        name: json.parse<String>('name') ?? '',
        description: json.parse<String>('description') ?? '' ,
        price: json.parse<double>('price') ?? 0.0 ,
        salePrice: json.parse<double>('salePrice') ?? 0.0 ,
        stock:json.parse<int>('stock') ?? 0 ,
        isActive: json.parse<bool>('isActive') ?? false,
        categoryId:json.parse<int>('categoryId') ?? 0 ,
        createdAt: DateTime.parse(json['createdAt']),
        updatedAt:DateTime.parse(json['updatedAt']),
        images: json.parseListOf('images', (i) => AdminProductImage.fromJson(i)) ?? [],
        category: json.parseNested('category', (i) => AdminProductCategory.fromJson(i))
    );
  }
}

class AdminProductImage {
  final String url;
  final int id;
  final int productId;

  AdminProductImage({required this.url, required this.id, required this.productId});

  factory AdminProductImage.fromJson(Map<String,dynamic> json){
    return AdminProductImage(
        url: json.parse<String>('url') ?? '',
        id: json.parse<int>('id') ?? 0,
        productId: json.parse<int>('productId') ?? 0
    );
  }
}

class AdminProductCategory {
  final int id;
  final String name;
  final int parentId;

  AdminProductCategory({required this.id, required this.name, required this.parentId});

  factory AdminProductCategory.fromJson(Map<String,dynamic> json){
    return AdminProductCategory(
        id: json.parse<int>('id') ?? 0,
        name: json.parse<String>('name') ?? '',
        parentId: json.parse<int>('parentId') ?? 0
    );
  }
}

class AdminProductPagination {
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  AdminProductPagination({required this.total, required this.page, required this.limit, required this.totalPages});

  factory AdminProductPagination.fromJson(Map<String,dynamic> json){
    return AdminProductPagination(
        total: json.parse<int>('total') ?? 0,
        page: json.parse<int>('page') ?? 0,
        limit: json.parse<int>('limit') ?? 0,
        totalPages: json.parse<int>('totalPages') ?? 0
    );
  }
}

