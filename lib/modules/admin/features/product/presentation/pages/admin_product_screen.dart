import 'package:ecomm/modules/admin/app/router/admin_router.dart';
import 'package:ecomm/utils/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';


class AdminProductScreen extends HookWidget {
  const AdminProductScreen({super.key});

  @override
  Widget build(BuildContext context) {




    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Product'),
        elevation: 0,
        backgroundColor: Colors.white,
        actions: [
          CustomButton(child: Text("Add Product"), onPressed: () {
            context.goNamed(AdminRoutes.addProduct);
          },)
        ],
      ),
      body: Center(),
    );
  }
}

