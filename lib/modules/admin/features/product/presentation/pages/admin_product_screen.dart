import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomm/config/theme/theme.dart';
import 'package:ecomm/modules/admin/app/router/admin_router.dart';
import 'package:ecomm/modules/admin/features/product/presentation/bloc/admin_product_bloc.dart';
import 'package:ecomm/utils/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';


class AdminProductScreen extends HookWidget {
  const AdminProductScreen({super.key});

  
  @override
  Widget build(BuildContext context) {
    
    useEffect(() {
      context.read<AdminProductBloc>().add(GetProductsByAdmin(20, 1));
    });
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Product'),
        elevation: 0,
        backgroundColor: Colors.white,
        actions: [
          CustomButton(
            padding: const EdgeInsets.symmetric(horizontal: 13.0),
            child: Text(
              "Add Product",
              style: AppTextStyles.bodyLarge(color: AppColors.white),
            ),
            onPressed: () {
              context.goNamed(AdminRoutes.addProduct);
            },
          )
        ],
      ),

      body: BlocConsumer<AdminProductBloc, AdminProductState>(
        listenWhen: (previous, current) {
          return previous.adminProductList != current.adminProductList;
        },
        listener: (context, state) {
          state.adminProductList.whenOrNull(
            success: (data) {
              final count = data.data?.products.length ?? 0;

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Products updated ($count items)'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          );
          state.adminProductList.whenOrNull(
            success: (data) {
              if ((data.data?.pagination?.page ?? 0) > 1) {
                debugPrint("Loaded page ${data.data?.pagination?.page}");
              }
            },
          );
          state.adminProductList.whenOrNull(
            error: (error, _) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(error)),
              );
            },
          );
        },

        builder: (context, state) {
          return state.adminProductList.maybeWhen(
            success: (data) {
              final products = data.data?.products ?? [];

              if (products.isEmpty) {
                return const Center(
                  child: Text("No products found"),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: products.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final product = products[index];
                  final imageUrl = product.images.isNotEmpty
                      ? product.images.first.url
                      : null;

                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        // Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: imageUrl != null
                              ? CachedNetworkImage(
                            imageUrl: "https://$imageUrl",
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            placeholder: (_, __) =>
                            const CircularProgressIndicator(strokeWidth: 2),
                            errorWidget: (_, __, ___) =>
                            const Icon(Icons.image_not_supported),
                          )
                              : const Icon(
                            Icons.image_not_supported,
                            size: 60,
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Product info
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              text: "Name : ",
                              children: [
                                TextSpan(
                                  text : product.name ?? '',
                                  style: AppTextStyles.bodyMedium(
                                    color: AppColors.black,
                                  ),
                                )
                              ]
                            ),
                          ),
                        ),

                        Expanded(
                          child: RichText(
                            text: TextSpan(
                                text: "Quantity : ",
                                children: [
                                  TextSpan(
                                    text : product.stock.toString() ?? "",
                                    style: AppTextStyles.bodyMedium(
                                      color: AppColors.black,
                                    ),
                                  )
                                ]
                            ),
                          ),
                        ),

                        Expanded(
                          child: RichText(
                            text: TextSpan(
                                text: "Price : ",
                                children: [
                                  TextSpan(
                                    text : product.price.toString() ?? "",
                                    style: AppTextStyles.bodyMedium(
                                      color: AppColors.black,
                                    ),
                                  )
                                ]
                            ),
                          ),
                        ),
                        Expanded(
                          child: IconButton(onPressed: () {
                            context.goNamed(AdminRoutes.editProduct,  pathParameters: {'id': product.id.toString()},extra:  {
                              'product' : product
                            });
                          }, icon: Icon(Icons.edit, size: 15,)),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            orElse: () => const Center(
              child: CircularProgressIndicator(),
            ),
          );
        },
      ),
    );
  }
}


