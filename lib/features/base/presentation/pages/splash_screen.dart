import 'dart:async';
import 'package:ecomm/config/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/theme.dart';
import '../../../../services/local_storage_manager.dart';

import '../../../../services/session_manager.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  final SessionManager session = SessionManager.instance;
  final LocalStorageManager localStorageManager = LocalStorageManager.instance;


  bool _isInitComplete = false;
  bool _isAnimationComplete = false;


  @override
  void initState() {

    super.initState();
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        // Navigate to the first route inside the user shell
        context.go('/home'); // this will automatically open UserShell
      }
    });
  }


  @override
  void dispose() {
    // _controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.colorPrimary,
      body: Center(
        child: Text("E-Comm"),
        // child: FadeTransition(
        //   opacity: _fadeAnimation,
        //   child: ScaleTransition(
        //     scale: _scaleAnimation,
        //     child: Column(
        //       crossAxisAlignment: CrossAxisAlignment.center,
        //       mainAxisAlignment: MainAxisAlignment.center,
        //       children: [
        //         Padding(
        //           padding: const EdgeInsets.all(8.0),
        //           child: SvgPicture.asset(
        //             AppLogos.woodenStreetWOBg,
        //             width: 150,
        //             height: 150,
        //           ),
        //         ),
        //         FadeTransition(
        //           opacity: _fadeAnimation,
        //           child: Text(
        //             textAlign: TextAlign.center,
        //             "Furniture... bonded with love",
        //             style: AppTextStyles.h3(
        //               color: Colors.white.withValues(alpha: 0.9),
        //             ),
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
      ),
    );
  }
}