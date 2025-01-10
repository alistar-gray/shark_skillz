import 'dart:async';
import 'dart:io';

import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/CustomAlert.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/loader.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/packagesModel.dart';
import 'package:sharkSkills/dashboard/view/ocean.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;
// ignore: depend_on_referenced_packages
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';

class Shop extends StatelessWidget {
  Shop({super.key});
  RxBool isStartPurchse = false.obs;
  DashboardController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Container(
        height: Utils.height(context),
        width: Utils.width(context),
        decoration: BoxDecoration(
            gradient: LinearGradient(
          colors: [
            DynamicColors.secondaryColorLight,
            DynamicColors.primaryColor,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        )),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            leadingWidth: 50,
            leading: Padding(
              padding: const EdgeInsets.only(left: 10, bottom: 5, top: 5),
              child: AppBarLeading(),
            ),
            centerTitle: true,
            title: Text(
              "Shop",
              style: josefRegular(),
            ),
            backgroundColor: Colors.transparent,
            automaticallyImplyLeading: false,
            elevation: 20,
            actions: [
              CoinWidget(color: DynamicColors.buttonColor),
              SizedBox(
                width: 10,
              ),
            ],
          ),
          body: GetBuilder<DashboardController>(builder: (controller) {
            if (controller.packagesModel == null) {
              return Center(
                child: LoaderClass(),
              );
            }

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Purchase Coins",
                      style: josefRegular(),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: controller.packagesModel!.data!.length,
                      itemBuilder: (context, index) {
                        PackagesData data =
                            controller.packagesModel!.data![index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: CustomContainer(
                            onTap: null,
                            color: DynamicColors.whiteColor,
                            buttonPrimaryColor: DynamicColors.buttonColor,
                            buttonSecondaryColor: DynamicColors.buttonColor,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              child: Row(
                                children: [
                                  svg.SvgPicture.asset(
                                    "assets/achievement/ach2.svg",
                                    height: 80,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${data.coins} Coins",
                                        style: josefRegular(
                                            color: DynamicColors.black,
                                            fontSize: 14),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      data.coins == 200 && Platform.isAndroid
                                          ? Text(
                                              "${controller.products.singleWhere((e) => e.id == "${data.coins}_coins_1").currencyCode} ${controller.products.singleWhere((e) => e.id == "${data.coins}_coins_1").rawPrice}",
                                              style: josefRegular(
                                                  color: DynamicColors.black,
                                                  fontSize: 14),
                                            )
                                          : Text(
                                              "${controller.products.singleWhere((e) => e.id == "${data.coins}_coins").currencyCode} ${controller.products.singleWhere((e) => e.id == "${data.coins}_coins").rawPrice}",
                                              style: josefRegular(
                                                  color: DynamicColors.black,
                                                  fontSize: 14),
                                            ),
                                    ],
                                  ),
                                  Spacer(),
                                  CustomButton(
                                    text: "Buy",
                                    isLong: false,
                                    onTap: () async {
                                      if (isStartPurchse.value) {
                                        return;
                                      } // Prevent further taps if processing

                                      // Set isProcessing to true before starting the purchase process
                                      isStartPurchse.value = true;
                                      final Completer<void> purchaseCompleter =
                                          Completer();

                                      final paymentWrapper =
                                          SKPaymentQueueWrapper();
                                      try {
                                        final transactions =
                                            await paymentWrapper.transactions();
                                        for (var transaction in transactions) {
                                          await paymentWrapper
                                              .finishTransaction(transaction);
                                        }
                                      } catch (e) {
                                        print(e);
                                      }

                                      controller
                                          .getInAppPurchaseStatus(data.id);
                                      if (controller.products.isNotEmpty) {
                                        alertCustomMethod(
                                          onWillPopActive: true,
                                          // ignore: use_build_context_synchronously
                                          context,
                                          titleText:
                                              "Do you want to purchase ${data.coins} coins",
                                          buttonText: "Yes",
                                          buttonText2: "No",
                                          click: () {
                                            Get.back();

                                            // Start the actual purchase and complete the Completer when done
                                            controller.inAppPurchase
                                                .buyConsumable(
                                              purchaseParam: data.coins ==
                                                          200 &&
                                                      Platform.isAndroid
                                                  ? PurchaseParam(
                                                      productDetails: controller
                                                          .products
                                                          .singleWhere(
                                                        (e) =>
                                                            e.id ==
                                                            "${data.coins}_coins_1",
                                                      ),
                                                    )
                                                  : PurchaseParam(
                                                      productDetails: controller
                                                          .products
                                                          .singleWhere(
                                                        (e) =>
                                                            e.id ==
                                                            "${data.coins}_coins",
                                                      ),
                                                    ),
                                            )
                                                .then((_) {
                                              purchaseCompleter.complete();
                                            });
                                          },
                                          closeClick: () {
                                            Get.back();
                                            purchaseCompleter.complete();
                                          },
                                          click2: () {
                                            Get.back();
                                            purchaseCompleter
                                                .complete(); // Complete the completer if "No" is clicked
                                          },
                                          theme: DynamicColors.primaryColor,
                                        );
                                      } else {
                                        BotToast.showText(
                                            text: "Error buying an item");
                                        purchaseCompleter
                                            .complete(); // Complete if no products available
                                      }

                                      await purchaseCompleter
                                          .future; // Wait until purchase completes
                                      isStartPurchse.value =
                                          false; // Reset the flag after the process completes
                                    },

                                    // print(isStartPurchse.value);
                                    // if (isStartPurchse.value) return;
                                    // isStartPurchse.value = true;
                                    // final paymentWrapper =
                                    //     SKPaymentQueueWrapper();
                                    // try {
                                    //   final transactions =
                                    //       await paymentWrapper.transactions();
                                    //   transactions
                                    //       .forEach((transaction) async {
                                    //     await paymentWrapper
                                    //         .finishTransaction(transaction);
                                    //   });
                                    // } catch (e) {
                                    //   isStartPurchse.value = false;
                                    //   print(e);
                                    // }
                                    // controller
                                    //     .getInAppPurchaseStatus(data.id);
                                    // if (controller.products.isNotEmpty) {
                                    //   alertCustomMethod(context,
                                    //       onWillPopActive: true,
                                    //       titleText:
                                    //           "Do you want to purchase ${data.coins} coins",
                                    //       buttonText: "Yes",
                                    //       buttonText2: "No", click: () {
                                    //     isStartPurchse.value = false;
                                    //     Get.back();
                                    //     controller.inAppPurchase.buyConsumable(
                                    //         purchaseParam: data.coins ==
                                    //                     200 &&
                                    //                 Platform.isAndroid
                                    //             ? PurchaseParam(
                                    //                 productDetails: controller
                                    //                     .products
                                    //                     .singleWhere((e) =>
                                    //                         e.id ==
                                    //                         "${data.coins}_coins_1"))
                                    //             : PurchaseParam(
                                    //                 productDetails: controller
                                    //                     .products
                                    //                     .singleWhere((e) =>
                                    //                         e.id ==
                                    //                         "${data.coins}_coins")));
                                    //   }, closeClick: () {
                                    //     isStartPurchse.value = false;
                                    //     Get.back();
                                    //   }, click2: () {
                                    //     isStartPurchse.value = false;
                                    //     Get.back();
                                    //   }, theme: DynamicColors.primaryColor);
                                    // } else {
                                    //   isStartPurchse.value = false;
                                    //   BotToast.showText(
                                    //       text: "Error buying an item");
                                    // }

                                    padding: EdgeInsets.symmetric(
                                        vertical: 6, horizontal: 40),
                                    borderColor: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    style: skranjiBold(
                                        color:
                                            DynamicColors.buttonSecondaryColor,
                                        fontSize: 15),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          }),
        ));
  }
}

class ShopModel {
  String title;
  String price;

  ShopModel({
    required this.title,
    required this.price,
  });
}
