import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashViewbody extends StatefulWidget {
  const SplashViewbody({super.key});

  @override
  State<SplashViewbody> createState() => _SplashViewbodyState();
}

class _SplashViewbodyState extends State<SplashViewbody>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> fade;

  @override
  void initState() {
    super.initState();
    fadeAnimation();
    tohome();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: 5),
        Image.asset('assets/Logo.png'),
        const SizedBox(height: 3),
        AnimatedBuilder(
          animation: fade,
          builder: (context, _) {
            return FadeTransition(
              opacity: fade,
              child: const Text(
                'Read any book, anytime, all for free',
                textAlign: TextAlign.center,
              ),
            );
          },
        ),
      ],
    );
  }

  void fadeAnimation() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    fade = CurvedAnimation(
      parent: animationController,
      curve: Curves.bounceInOut,
    );
    animationController.forward();
  }

  void tohome() {
    Future.delayed(const Duration(seconds: 5), () {
      // Get.to(
      // () => Homeview(),
      // transition: Transition.fade,
      // duration: Duration(milliseconds: 250),
      //);
      context.push('/homeview');
    });
  }
}
