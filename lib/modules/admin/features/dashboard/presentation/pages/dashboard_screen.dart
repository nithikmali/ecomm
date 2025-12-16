import 'dart:typed_data';

import 'package:ecomm/utils/enums/enums.dart';
import 'package:ecomm/utils/widgets/text_field_component.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:image_picker/image_picker.dart';



class DashboardScreen extends HookWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(centerTitle: false, title: Text("Dashboard"),),
      body: Text("Dashboard")
    );
  }
}




class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Users"),
      ),
    );
  }
}
