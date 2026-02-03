import 'package:flutter/material.dart';
import 'package:hungry/core/constants/App_Color.dart';
import 'package:hungry/features/home/model/catigory_model.dart';

class FoodCategory extends StatefulWidget {
  const FoodCategory({super.key,});


  @override
  State<FoodCategory> createState() => _FoodCategoryState();
}

class _FoodCategoryState extends State<FoodCategory> {
  List<CatigoryModel>Catigory=[
    CatigoryModel(catigoryname: 'All',),
    CatigoryModel(catigoryname: 'Combos',),
    CatigoryModel(catigoryname: 'Sliders',),
    CatigoryModel(catigoryname: 'Classic',),
  ];
  late int currentindex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      child: ListView.builder(
        itemCount: Catigory.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => GestureDetector(
          onTap: () => setState(() {
            currentindex = index;
          }),
          child: Container(
            margin: EdgeInsets.all(5),

            width: 80,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: currentindex == index
                  ? AppColors.primarcolor
                  : Colors.grey.shade300,
            ),

            child: Center(
              child: Text(
                Catigory[index].catigoryname,
                style: TextStyle(
                  color: currentindex == index
                      ? Colors.white
                      : Colors.grey.shade700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
