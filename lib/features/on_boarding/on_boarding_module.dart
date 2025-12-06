import 'package:get/get.dart';
import 'view/splash_screen.dart';

class OnBoardingModule {
  static final splashPage = GetPage(
    name: '/',
    page: () => const SplashScreen(),
  );
  static final pages = [splashPage];
}
