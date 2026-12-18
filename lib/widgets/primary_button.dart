import 'package:flutter/material.dart';
import 'package:my_car/constant/app_colors.dart';

class PrimaryButton extends StatelessWidget {
  final String buttonlabel;
  final Color? backgroundColor;
  final Color? textcolor;
  const new({
    super.key,
    required this.buttonlabel,
    this.backgroundColor,
    this.textcolor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(backgroundColor?? AppColors.greyColor)
      ),
      child: Text(
        buttonlabel,
        style: TextStyle(
          color: textcolor ?? AppColors.textColor,
          fontSize: 12,
          fontWeight: .bold,
        ),
      ),
    );
  }
}
