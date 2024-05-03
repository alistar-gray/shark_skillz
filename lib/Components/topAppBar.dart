import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:flutter/material.dart';

class TopAppBar extends StatelessWidget {
  const TopAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 50,
              width: 35,
              alignment: Alignment.center,
              padding: EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: DynamicColors.whiteColor.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                'assets/appBarBack.png',
                color: DynamicColors.textColor,
              ),
            ),
          ),
          Expanded(
            child: Text(
              "Contract Details",
              style: skranjiRegular(
                  fontSize: 22, color: DynamicColors.textColor),
            ),
          )
        ],
      ),
    );
  }
}
