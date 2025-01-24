import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

class AppBarLeading extends StatelessWidget {
  const AppBarLeading({
    super.key,
    this.onTap,
    this.icon,
    this.padding = const EdgeInsets.symmetric(vertical: 3),
  });
  final VoidCallback? onTap;
  final IconData? icon;
  final EdgeInsets padding;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: GestureDetector(
        onTap: onTap ??
            () {
              Get.back();
            },
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              gradient: LinearGradient(
                colors: [
                  DynamicColors.buttonPrimaryColor,
                  DynamicColors.buttonSecondaryColor,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              )),
          child: Padding(
            padding:
                const EdgeInsets.only(top: 2, left: 2, right: 2, bottom: 4),
            child: Container(
              decoration: BoxDecoration(
                  color: DynamicColors.buttonColor,
                  borderRadius: BorderRadius.circular(5)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Icon(
                  icon ?? Icons.arrow_back_ios_new_sharp,
                  color: DynamicColors.buttonSecondaryColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AppBarLeadingToHome extends StatelessWidget {
  const AppBarLeadingToHome({
    super.key,
    this.onTap,
    this.child,
    this.padding = const EdgeInsets.symmetric(vertical: 3),
  });
  final VoidCallback? onTap;
  final Widget? child;
  final EdgeInsets padding;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ??
          () {
            Get.offNamedUntil(
                Routes.dashboard, ModalRoute.withName(Routes.dashboard));
          },
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            gradient: LinearGradient(
              colors: [
                DynamicColors.buttonPrimaryColor,
                DynamicColors.buttonSecondaryColor,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            )),
        child: Padding(
          padding: const EdgeInsets.only(top: 2, left: 2, right: 2, bottom: 4),
          child: Container(
            decoration: BoxDecoration(
                color: DynamicColors.buttonColor,
                borderRadius: BorderRadius.circular(5)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
