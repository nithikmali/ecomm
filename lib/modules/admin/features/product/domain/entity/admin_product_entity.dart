import 'package:ecomm/modules/admin/features/product/data/model/admin_product_model.dart';
import 'package:equatable/equatable.dart';

class AdminProductEntityDataWrapper extends Equatable{
  final int statusCode;
  final String message;
  final bool success;
  final AdminProductEntityData? data;

  const AdminProductEntityDataWrapper({required this.statusCode, required this.message, required this.success, required this.data});

  @override
  List<Object?> get props => [
    statusCode,
    message,
    success,
    data,
  ];
}
extension AdminProductEntityDataWrapperx on AdminProductModelDataWrapper {
  AdminProductEntityDataWrapper toEntity() {
    return AdminProductEntityDataWrapper(statusCode: statusCode, message: message, success: success, data: data?.toEntity());
  }
}



class AdminProductEntityData extends Equatable{
  final List<AdminProductEntity> products;
  final AdminProductPaginationEntity? pagination;

  const AdminProductEntityData({required this.products, required this.pagination});

  @override
  List<Object?> get props => [
    products,
    pagination,
  ];
}
extension AdminProductEntityDataWrapperX on AdminProductModelData{
  AdminProductEntityData toEntity(){
    return AdminProductEntityData(products: products.map((i) => i.toEntity()).toList() , pagination: pagination?.toEntity());
  }
}

class AdminProductEntity extends Equatable{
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
  final List<AdminProductImageEntity> images;
  final AdminProductCategoryEntity? category;

  const AdminProductEntity({required this.id, required this.name, required this.description, required this.price, required this.salePrice, required this.stock, required this.isActive, required this.categoryId, required this.createdAt, required this.updatedAt, required this.images, required this.category});

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    price,
    salePrice,
    stock,
    isActive,
    categoryId,
    createdAt,
    updatedAt,
    images,
    category,
  ];
}

extension AdminProductEntityx on AdminProductModel {
  AdminProductEntity toEntity(){
    return AdminProductEntity(id: id, name: name, description: description, price: price, salePrice: salePrice, stock: stock, isActive: isActive, categoryId: categoryId, createdAt: createdAt, updatedAt: updatedAt, images: images.map((i) => i.toEntity()).toList(), category: category?.toEntity());
  }
}

class AdminProductPaginationEntity extends Equatable{
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  const AdminProductPaginationEntity({required this.total, required this.page, required this.limit, required this.totalPages});

  @override
  List<Object?> get props => [
    total,
    page,
    limit,
    totalPages,
  ];
}
extension AdminProductPaginationEntityx on AdminProductPagination {
  AdminProductPaginationEntity toEntity() {
    return AdminProductPaginationEntity(total: total, page: page, limit: limit, totalPages: totalPages);

  }
}
class AdminProductCategoryEntity extends Equatable{
  final int id;
  final String name;
  final int parentId;

  const AdminProductCategoryEntity({required this.id, required this.name, required this.parentId});

  @override
  List<Object?> get props => [
    id,
    name,
    parentId,
  ];
}

extension AdminProductCategoryx on AdminProductCategory{
  AdminProductCategoryEntity toEntity(){
    return AdminProductCategoryEntity(id: id, name: name, parentId: parentId);
  }
}

class AdminProductImageEntity extends Equatable{
  final String url;
  final int id;
  final int productId;

  const AdminProductImageEntity({required this.url, required this.id, required this.productId});

  @override
  List<Object?> get props => [
    url,
    id,
    productId,
  ];
}

extension AdminProductImageEntityx on AdminProductImage{
  AdminProductImageEntity toEntity() {
    return AdminProductImageEntity(url: url, id: id, productId: productId);
  }


}