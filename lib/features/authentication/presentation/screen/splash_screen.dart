import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/utils/images.dart';

import '../../../../core/routes/paths.dart' as path;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _redirect();
  }

  Future<void> _redirect() async {
    PermissionStatus status = await Permission.location.request();

    if (status.isDenied) {
      // User denied location permission, exit the app
      SystemNavigator.pop();
    }
    
    Position position = await Geolocator.getCurrentPosition();
    // context.go(path.home);
    context.go(path.onboarding);
    // context.go(path.welcome);

    if (!mounted) {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            splashScreenImage, // Replace with your image path
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Opacity(
            opacity: 0.5, // Adjust opacity value as required
            child: Container(
              color: const Color.fromRGBO(0, 0, 0, 1),
            ),
          ),
          Center(
            child: SvgPicture.asset(
              yallaGaiWhiteLogo, 
              width: 150,
              height: 150,
              color: white,// Replace with your image path
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            bottom: 0,
            child: Image.asset(
                splashBuildingsImage, // Replace with your image path
                fit: BoxFit.contain,
                width: MediaQuery.of(context).size.width),
          ),

          // Add your widgets on top of the background image and overlay here
        ],
      ),
    );
  }
}
