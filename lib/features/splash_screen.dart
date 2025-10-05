import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:coffee_app/core/utils/app_Styles.dart';
import 'package:coffee_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
   import '../core/utils/app_images.dart';
import '../core/helper/MyNavigator.dart';
import '../core/utils/custombuttom.dart';
import 'home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _btnController;

  late Animation<Offset> _logoSlide;
  late Animation<double> _logoFade;

  late Animation<Offset> _btnSlide;
  late Animation<double> _btnScale;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..forward();

    _logoSlide = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeOut,
    ));

    _logoFade = CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeIn,
    );

    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();

    _btnSlide = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _btnController,
      curve: Curves.easeOutBack,
    ));

    _btnScale = CurvedAnimation(
      parent: _btnController,
      curve: Curves.elasticOut,
    );
  }

  @override
  void dispose() {
    _logoController.dispose();
    _btnController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.cover,
              child: Image.asset(Images.splash),
            ),
          ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: AppColors.splashContainer,
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),

          Positioned(
            top: 130.h,
            left: 15.w,
            child: SlideTransition(
              position: _logoSlide,
              child: FadeTransition(
                opacity: _logoFade,
                child: Text(
                  "Cazy Cup",
                  style:AppStyles.TextStyleCazy_Cup,
                ),
              ),
            ),
          ),

          Positioned(
            top: 210.h,
            left: 40.w,
            right: 40.w,
            child: AnimatedTextKit(
              animatedTexts: [
                TypewriterAnimatedText(
                  "It is never too late for coffee.",
                  textStyle: AppStyles.TextStylecaption,
                  speed: const Duration(milliseconds: 120),
                ),
              ],
              totalRepeatCount: 1,
              pause: const Duration(milliseconds: 500),
              displayFullTextOnTap: true,
              stopPauseOnTap: true,
            ),
          ),

          Positioned(
            bottom: 90.h,
            left: 0,
            right: 0,
            child: Center(
              child: CustomBtn(
                text: "Get Start",
                width: 250.w,
                height: 50.h,
                onPressed: () {
                  MyNavigator.goTo(
                    context,
                    const HomeScreen(),
                    type: NavigatorType.pushReplacement,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
