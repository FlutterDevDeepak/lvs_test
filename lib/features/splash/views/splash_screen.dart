import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/providers/app_providers.dart';

class SplashScreen extends HookConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = useAnimationController(
      duration: const Duration(milliseconds: 2000),
    );

    final logoFadeAnimation = useMemoized(
      () => Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: controller,
          curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
        ),
      ),
      [controller],
    );

    final logoScaleAnimation = useMemoized(
      () => Tween<double>(begin: 0.5, end: 1.0).animate(
        CurvedAnimation(
          parent: controller,
          curve: const Interval(0.0, 0.7, curve: Curves.easeOutBack),
        ),
      ),
      [controller],
    );

    final taglineFadeAnimation = useMemoized(
      () => Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: controller,
          curve: const Interval(0.6, 1.0, curve: Curves.easeIn),
        ),
      ),
      [controller],
    );

    useEffect(() {
      controller.forward();

      Future.delayed(const Duration(milliseconds: 2800), () {
        if (context.mounted) {
          final auth = ref.read(authServiceProvider);
          if (auth.currentUser != null) {
            context.go(AppRouter.home);
          } else {
            context.go(AppRouter.login);
          }
        }
      });
      return null;
    }, const []);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Center(
            child: AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Opacity(
                      opacity: logoFadeAnimation.value,
                      child: Transform.scale(
                        scale: logoScaleAnimation.value,
                        child: Hero(
                          tag: 'appLogo',
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(28),
                            child: Image.asset(
                              AppAssets.logo,
                              width: 140,
                              height: 140,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Opacity(
                      opacity: taglineFadeAnimation.value,
                      child: const Text(
                        'Stream • Connect • Go Live',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryGreen,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 64.0),
              child: AnimatedBuilder(
                animation: controller,
                builder: (context, child) {
                  return Opacity(
                    opacity: taglineFadeAnimation.value,
                    child: SizedBox(
                      width: 100,
                      height: 3,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(1.5),
                        child: const LinearProgressIndicator(
                          backgroundColor: Color(0xFFF1F8E9),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primaryGreen,
                          ),
                        ),
                      ),
                    ),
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
