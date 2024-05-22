import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';

class Wallet extends StatelessWidget {
  const Wallet({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.secondaryColor.withOpacity(0.8),
      appBar: AppBar(
        elevation: 5,
        backgroundColor: DynamicColors.secondaryColor,
        automaticallyImplyLeading: false,
        title: Text(
          "Coin Wallet",
          style: skranjiRegular(color: DynamicColors.whiteColor),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 20,
            ),
            Text(
              "My Account",
              style: skranjiRegular(),
            ),
            SizedBox(
              height: 10,
            ),
            CustomContainer(
              width: double.infinity,
              buttonPrimaryColor: DynamicColors.buttonColor,
              buttonSecondaryColor: DynamicColors.buttonColor,
              color: DynamicColors.whiteColor,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Total balance of coins",
                      style: skranjiRegular(
                          color: DynamicColors.buttonColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w100),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "10k coins",
                      style: skranjiRegular(
                          color: DynamicColors.buttonColor,
                          fontSize: 22,
                          fontWeight: FontWeight.w100),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total coins spent",
                        style: skranjiRegular(fontSize: 13),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      CustomContainer(
                        width: double.infinity,
                        buttonPrimaryColor: DynamicColors.buttonColor,
                        buttonSecondaryColor: DynamicColors.buttonColor,
                        color: DynamicColors.whiteColor,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 15, horizontal: 10),
                          child: Text(
                            "3k coins",
                            style: skranjiRegular(
                                color: DynamicColors.buttonColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w100),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 20,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total coins purchased",
                        style: skranjiRegular(fontSize: 13),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      CustomContainer(
                        width: double.infinity,
                        buttonPrimaryColor: DynamicColors.buttonColor,
                        buttonSecondaryColor: DynamicColors.buttonColor,
                        color: DynamicColors.whiteColor,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 15, horizontal: 10),
                          child: Text(
                            "7k coins",
                            style: skranjiRegular(
                                color: DynamicColors.buttonColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w100),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // SizedBox(
            //   height: 20,
            // ),
            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: [
            //     Text(
            //       "Total coins purchased",
            //       style: skranjiRegular(fontSize: 13),
            //     ),
            //     SizedBox(
            //       height: 10,
            //     ),
            //     CustomContainer(
            //       buttonPrimaryColor: DynamicColors.buttonColor,
            //       buttonSecondaryColor: DynamicColors.buttonColor,
            //       color: DynamicColors.whiteColor,
            //       child: Padding(
            //         padding: const EdgeInsets.only(
            //             top: 15,bottom: 15, left: 10,right: 80),
            //         child: Text(
            //           "6k coins",
            //           style: skranjiRegular(
            //               color: DynamicColors.buttonColor,
            //               fontSize: 16,
            //               fontWeight: FontWeight.w100),
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
            SizedBox(
              height: 20,
            ),
            Text(
              "Transaction History",
              style: skranjiRegular(),
            ),
            SizedBox(
              height: 10,
            ),
            CustomContainer(
              width: double.infinity,
              buttonPrimaryColor: DynamicColors.buttonColor,
              buttonSecondaryColor: DynamicColors.buttonColor,
              color: DynamicColors.whiteColor,
              child: Padding(
                padding:
                const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Transaction Type",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                        Spacer(),
                        Text(
                          "Buy",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        Text(
                          "Coin:",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                        Spacer(),
                        Text(
                          "100",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        Text(
                          "Amount:",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                        Spacer(),
                        Text(
                          "\$1.49",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        Text(
                          "Date & Time:",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                        Spacer(),
                        Text(
                          "Oct 15, 2023, 09:30 AM",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),

                  ],
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            CustomContainer(
              width: double.infinity,
              buttonPrimaryColor: DynamicColors.buttonColor,
              buttonSecondaryColor: DynamicColors.buttonColor,
              color: DynamicColors.whiteColor,
              child: Padding(
                padding:
                const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Transaction Type",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                        Spacer(),
                        Text(
                          "Buy",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        Text(
                          "Coin:",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                        Spacer(),
                        Text(
                          "100",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        Text(
                          "Amount:",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                        Spacer(),
                        Text(
                          "\$1.49",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        Text(
                          "Date & Time:",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                        Spacer(),
                        Text(
                          "Oct 15, 2023, 09:30 AM",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),

                  ],
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      )),
    );
  }
}
