import 'package:flutter/material.dart';
import 'package:my_car/constant/app_colors.dart';
import 'package:my_car/model/car_model.dart';
import 'package:my_car/widgets/primary_button.dart';

class ProductCardWidget extends StatelessWidget {
  final CarModel carDetail;
  const new({super.key, required this.carDetail });

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 300,
      width: double.infinity,
      padding: .all(17),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: .circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(30),
            blurRadius: 10,
            spreadRadius: 6,
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: .circular(24),
            child: Image.asset(
              carDetail.image,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(height: 30),

          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                carDetail.name,
                style: TextStyle(
                  color: AppColors.textColor,
                  fontWeight: .bold,
                  fontSize: 18,
                ),
              ),
              Text(
                carDetail.price,
                style: TextStyle(
                  color: AppColors.textColor,
                  fontWeight: .bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text(
                carDetail.descripstion,
                style: TextStyle(
                  color: AppColors.textColor,
                  fontWeight: .w500,
                  fontSize: 13,
                ),
              ),

              Spacer(),

              PrimaryButton(
                buttonlabel: "View",
                backgroundColor: AppColors.primaryColor,
                textcolor: AppColors.backgroundColor,
              ),
              SizedBox(width: 7.5),
              PrimaryButton(buttonlabel: "Edit"),
            ],
          ),
        ],
      ),
    );
  }
}
