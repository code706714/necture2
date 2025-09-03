import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nacture2/core/routs/navigatoin.dart';
import 'package:nacture2/core/utils/colors.dart';
import 'package:nacture2/features/auth/view/start.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
    navigateAndReplace(context, Start());
    });
  }
  Widget build(BuildContext context) {
    var svgPicture = SvgPicture;
    return Scaffold(
      backgroundColor: AppColor.mainColor,
      body: Center(
       child: 
          SvgPicture.asset(
        'assets/image/Group 1.svg',
         width: 80,
         height: 80,
      ), 
      ),
    );
  }
}