import 'package:flutter/material.dart';
import 'package:imagegen/core/theme/colors.dart';

class AppText extends StatelessWidget {
  final String? data;
  final FontWeight? weight;
  final double? size;
  final Color? color;
  final Color? decorColor;
  const AppText({
    super.key,
    this.data,
    this.weight,
    this.size,
    this.color,
    this.decorColor,
  });

  @override
  Widget build(BuildContext context) {
    double screenRatio = MediaQuery.of(context).size.width / 375;
    return Text(
      data ?? '',
      style: TextStyle(
        fontWeight: weight ?? FontWeight.w500,
        fontSize: size ?? 12 * screenRatio,
        color: color ?? AppColors.black,
        decorationColor: decorColor ?? AppColors.black,
      ),
    );
  }
}
