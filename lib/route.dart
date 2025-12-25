import 'package:get/get.dart';
import 'features/on_boarding/on_boarding_module.dart';
import 'features/users/users_module.dart';

List<GetPage<dynamic>> pages = [
  GetPage(
    name: OnBoardingModule.splashScreenRoute,
    page: OnBoardingModule.splashScreen,
    binding: OnBoardingModule.splashScreenBindings(),
  ),
  GetPage(
    name: UsersModule.route,
    page: UsersModule.usersScreen,
    binding: UsersModule.usersScreenBindings(),
  ),
];
