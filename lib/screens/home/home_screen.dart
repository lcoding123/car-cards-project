import 'package:flutter/material.dart';
import 'package:my_car/constant/app_colors.dart';
import 'package:my_car/constant/car_data.dart';
import 'package:my_car/widgets/product_card_widget.dart';

class HomeScreen extends StatelessWidget {
  new({super.key});

  final List filterList = ["Active", "Sold", "Pending"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgrounfColor,
      appBar: AppBar(
        leading: Container(
          margin: .all(8),
          decoration: BoxDecoration(
            color: AppColors.greyColor,
            borderRadius: .circular(8),
          ),
          child: Icon(Icons.menu),
        ),
        title: Text(
          "My Car",
          style: TextStyle(color: AppColors.textColor, fontWeight: .bold),
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 37,
            child: ListView.builder(
              itemCount: filterList.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final isSelected = index == 0;
                return Container(
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryColor
                        : AppColors.greyColor,
                    borderRadius: .circular(30),
                  ),
                  width: 100,
                  padding: .symmetric(horizontal: 12, vertical: 8),
                  alignment: .center,
                  margin: .only(right: 12),
                  child: Text(
                    filterList[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textColor,
                      fontWeight: .w500,
                      fontSize: 12,
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: CarData.carList.length,
              itemBuilder: (context, index) {
                return ProductCardWidget(carDetail: CarData.carList[index]);
              },
            ),
          ),

          // ProductCardWidget(),
        ],
      ),
    );
  }
}
