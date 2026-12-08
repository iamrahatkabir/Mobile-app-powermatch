import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../theme/app_colors.dart';

/// Splash (Figma: "1. Splash Screen", node 15893:3938).
/// Shows the logo, then fades to Login.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const duration = Duration(seconds: 2);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(SplashScreen.duration, () {
      if (mounted) Navigator.of(context).pushReplacementNamed(AppRoutes.login);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Center(
          // Figma: 151×150 group; mark sits 12.5px left of center, wordmark below.
          child: SizedBox(
            width: 151,
            height: 150,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 15,
                  child: SvgPicture.asset(
                    'assets/images/brand/logomark_96.svg',
                    width: 96,
                    height: 96,
                  ),
                ),
                Positioned(
                  top: 108,
                  left: 0,
                  child: SvgPicture.asset(
                    'assets/images/brand/logotype.svg',
                    width: 151,
                    height: 42,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
