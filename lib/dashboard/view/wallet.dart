import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/loader.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/transactionHistoryModel.dart';

class Wallet extends StatelessWidget {
   Wallet({super.key});
  DashboardController controller = Get.find();

  String get totalBalance  => balance();
  String get purchaseCoins  => purchase();
  String get spendCoins  => spend();

  String balance(){
    if(controller.coinsModel == null){
      return "";
    }else{
      return controller.coinsModel!.data!.totalUserCoins.toString();
    }
  }
   String purchase(){
     if(controller.coinsModel == null){
       return "";
     }else{
       return controller.coinsModel!.data!.totalPurchasedCoins.toString();
     }
   }
   String spend(){
     if(controller.coinsModel == null){
       return "";
     }else{
       return controller.coinsModel!.data!.totalSpendingCoins.toString();
     }
   }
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
      body: GetBuilder<DashboardController>(builder: (controller) {
        if(controller.transactionHistoryModel == null){
          return Center(
            child: LoaderClass(),
          );
        }
        return SingleChildScrollView(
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
                            "$totalBalance coins",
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
                                  "$spendCoins coins",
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
                                  "$purchaseCoins coins",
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

                  ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemCount: controller.transactionHistoryModel!.data!.data!.length,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context,index){
                        TransactionHistoryData data = controller.transactionHistoryModel!.data!.data![index];
                    return  Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: CustomContainer(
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
                                    data.transactionType!.capitalizeFirst!,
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
                                    data.package!.coins.toString(),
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
                                    "\$${data.package!.amount}",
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
                                    DateFormat("MMM dd, yyyy, hh:mm a").format(data.createdAt!),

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
                    );
                  }),
                  SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ));
      }),
    );
  }
}
