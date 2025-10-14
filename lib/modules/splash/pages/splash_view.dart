import 'package:flutter/material.dart';
import 'package:news_app_c16/core/routes/page_routes_name.dart';
import 'package:news_app_c16/gen/assets.gen.dart';
import 'package:news_app_c16/main.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      navigatorKey.currentState!.pushNamedAndRemoveUntil(
        PageRoutesName.home,
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Assets.images.appLogoImg.image(),
    );
  }
}
