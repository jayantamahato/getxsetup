import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagegen/core/common/widgets/bottom_sheet.dart';
import 'package:imagegen/core/common/widgets/primary_button.dart';
import 'package:imagegen/core/common/widgets/snack_bar.dart';
import 'package:imagegen/features/on_boarding/on_boarding_module.dart';
import 'package:imagegen/features/users/users_module.dart';

import '../../../core/common/widgets/alert_box.dart';
import '../../../core/common/widgets/app_text.dart';
import '../../../utils/utils.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Get.toNamed(UsersModule.route);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: Utils.screenHeight(context: context),
        width: Utils.screenWidth(context: context),
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            AppText(
              text: 'Splash Screen',
              size: FontSize.XXL,
              weight: FontWeightOption.bold,
            ),
            AppText(
              text: Utils.formattedDate(),
              size: FontSize.XXL,
              weight: FontWeightOption.bold,
            ),
            PrimaryButton(
              isLoading: false,
              title: 'Alert Box',
              onPressed: () async {
                await showAlertBox(
                  context: context,
                  onDone: () {},
                  header: "Test",
                  desc: "This is a test alert box",
                );
              },
            ),
            PrimaryButton(
              isLoading: false,
              title: 'Snackbar',
              onPressed: () {
                showSnackBar(
                  context: context,
                  message: 'this is a test snack bar',
                  type: Type.warning,
                );
              },
            ),
            PrimaryButton(
              isLoading: false,
              title: 'Bottom sheet',
              onPressed: () {
                showAppSheet(
                  context: context,
                  content: Container(child: Text("this is a test sheet")),
                  title: "Test sheet",
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
