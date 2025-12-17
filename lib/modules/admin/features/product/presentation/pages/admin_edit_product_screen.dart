import 'package:ecomm/modules/admin/features/product/domain/entity/admin_product_entity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../utils/enums/enums.dart';
import '../../../../../../utils/widgets/text_field_component.dart';
import '../bloc/admin_product_bloc.dart';
class AdminEditProductScreen extends HookWidget {
  final AdminProductEntity product;
  const AdminEditProductScreen({super.key, required  this.product});

  @override
  Widget build(BuildContext context) {



    final productNameController = useTextEditingController();
    final productDescriptionController = useTextEditingController();
    final productPriceController = useTextEditingController();
    final productStockController = useTextEditingController();
    final productSkuController = useTextEditingController();

    final isActive = useState<bool>(true);


    useEffect(() {
productNameController.text = product.name;
productDescriptionController.text = product.description;
productPriceController.text = product.price.toString();
productStockController.text = product.stock.toString();
productSkuController.text =  '';
isActive.value = product.isActive;

    });




    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Add New Product'),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Icons.inventory_2_outlined,
                                  color: Colors.blue[700],
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 16),
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Product Information',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Fill in the details below to add a new product',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 32),

                          // Product Name
                          CustomTextField(
                            controller: productNameController,
                            label: 'Product Name',
                            hint: 'Enter product name',
                            validationType: ValidationType.required,
                          ),
                          const SizedBox(height: 20),

                          // Product Description
                          CustomTextField(
                            controller: productDescriptionController,
                            label: 'Description',
                            hint: 'Enter product description',
                            validationType: ValidationType.required,
                            maxLines: 4,
                          ),
                          const SizedBox(height: 20),

                          // Price and Stock Row
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  controller: productPriceController,
                                  label: 'Price',
                                  hint: '0.00',
                                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                                  validationType: ValidationType.required,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: CustomTextField(
                                  controller: productStockController,
                                  label: 'Stock Quantity',
                                  hint: '0',
                                  validationType: ValidationType.required,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // SKU and Category Row
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  controller: productSkuController,
                                  label: 'SKU',
                                  hint: 'Product SKU',
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RichText(
                                      text: const TextSpan(
                                        text: 'Category',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: ' *',
                                            style: TextStyle(color: Colors.red),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 8),

                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // Active Status Toggle
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.visibility_outlined,
                                      color: Colors.grey[700],
                                    ),
                                    const SizedBox(width: 12),
                                    const Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Active Status',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14,
                                          ),
                                        ),
                                        Text(
                                          'Make product visible to customers',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Switch(
                                  value: isActive.value,
                                  onChanged: (value) {
                                    isActive.value = value;
                                  },
                                  activeColor: Colors.green,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Images Section
                          const Text(
                            'Product Images',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 12),



                          // Submit Button
                          BlocBuilder<AdminProductBloc, AdminProductState>(
                            builder: (context, state) {
                              final isLoading = state.createProductResponse.maybeWhen(
                                loading: () => true,
                                orElse: () => false,
                              );

                              return SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: isLoading ? null : () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue[600],
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: isLoading
                                      ? const SizedBox(
                                    height: 24,
                                    width: 24,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                      : const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add_circle_outline),
                                      SizedBox(width: 8),
                                      Text(
                                        'Create Product',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget to display image thumbnail with upload status
class _ImageThumbnail extends StatelessWidget {
  final UploadedImageData imageData;
  final int index;
  final ImageUploadStatus? status;
  final VoidCallback onRemove;

  const _ImageThumbnail({
    required this.imageData,
    required this.index,
    this.status,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: status == ImageUploadStatus.success
                  ? Colors.green
                  : status == ImageUploadStatus.failed
                  ? Colors.red
                  : Colors.grey[300]!,
              width: 2,
            ),
            image: DecorationImage(
              image: MemoryImage(imageData.bytes),
              fit: BoxFit.cover,
            ),
          ),
        ),

        // Upload status overlay
        if (status == ImageUploadStatus.uploading)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.black54,
              ),
              child: const Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              ),
            ),
          ),

        // Success indicator
        if (status == ImageUploadStatus.success)
          Positioned(
            bottom: 4,
            right: 4,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                color: Colors.white,
                size: 16,
              ),
            ),
          ),

        // Failed indicator
        if (status == ImageUploadStatus.failed)
          Positioned(
            bottom: 4,
            right: 4,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline,
                color: Colors.white,
                size: 16,
              ),
            ),
          ),

        // Remove button (only when not uploading)
        if (status != ImageUploadStatus.uploading)
          Positioned(
            top: 4,
            right: 4,
            child: GestureDetector(
              onTap: onRemove,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
          ),
      ],
    );
  }
}