import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/loader.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/transactionHistoryModel.dart';

import '../../Routes/app_pages.dart';

class Wallet extends StatefulWidget {
  Wallet({super.key});

  @override
  State<Wallet> createState() => _WalletState();
}

class _WalletState extends State<Wallet> {
  DashboardController controller = Get.find();

  List<String> coinsBreakdown = [
    "When a user creates an account they are awarded 200 SharkCoins",
    "A stage costs 10 SharkCoins to enter",
    "A user is awarded 20 SharkCoins if they pass a stage",
    "A challenge costs 10 SharkCoins to enter",
    "A quest cost 10 SharkCoins to enter",
    "A user is awarded 20 SharkCoins if they pass a quest",
    "SharkCoins are awarded for completing badges which can be viewed in the profile section"
  ];

  String get totalBalance => balance();

  String get purchaseCoins => purchase();

  String get spendCoins => spend();

  String get earnedCoins => earned();

  String balance() {
    if (controller.coinsModel == null) {
      return "";
    } else {
      return controller.coinsModel?.data?.totalUserCoins.toString() ?? "";
    }
  }

  String purchase() {
    if (controller.coinsModel == null) {
      return "";
    } else {
      return controller.coinsModel?.data?.totalPurchasedCoins.toString() ?? "";
    }
  }

  String spend() {
    if (controller.coinsModel == null) {
      return "";
    } else {
      return controller.coinsModel?.data?.totalSpendingCoins.toString() ?? "";
    }
  }

  String earned() {
    if (controller.coinsModel == null) {
      return "";
    } else {
      int _totalEarned = 0;
      if (controller.coinsModel!.data!.totalUserCoins != null &&
          controller.coinsModel!.data!.totalSpendingCoins != null &&
          controller.coinsModel!.data!.totalPurchasedCoins != null) {
        _totalEarned = (controller.coinsModel!.data!.totalUserCoins! +
                controller.coinsModel!.data!.totalSpendingCoins!) -
            controller.coinsModel!.data!.totalPurchasedCoins!;
        _totalEarned = _totalEarned - 200;
      } else {}

      return _totalEarned.toString();
    }
  }

  @override
  void initState() {
    controller.scrollController.addListener(() {
      if (controller.scrollController.position.pixels ==
          controller.scrollController.position.maxScrollExtent) {
        controller.getTransactionHistoryWithPagination();
      }
    });
    super.initState();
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
        if (controller.transactionHistoryModel.value.data == null) {
          return Center(
            child: LoaderClass(),
          );
        }
        return SingleChildScrollView(
            controller: controller.scrollController,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  CustomContainer(
                    width: Utils.width(context),
                    buttonPrimaryColor: DynamicColors.buttonColor,
                    buttonSecondaryColor: DynamicColors.buttonColor,
                    isGradient: true,
                    buttonGradientColor1: DynamicColors.buttonPrimaryColor,
                    buttonGradientColor2: DynamicColors.buttonSecondaryColor,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Purchase Coins",
                            style: josefRegular(
                                color: DynamicColors.buttonColor, fontSize: 25),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.25,
                            child: CustomButton(
                              text: "Buy",
                              isLong: true,
                              onTap: () {
                                Get.toNamed(Routes.shop);
                              },
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 20),
                              borderColor: Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              style: skranjiBold(
                                  color: Colors.white, fontSize: 17),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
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
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 10),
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

                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.2,
                    width: MediaQuery.of(context).size.height,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Coins breakdown detail",
                          style: skranjiRegular(fontSize: 13),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Expanded(
                          child: CustomContainer(
                            width: double.infinity,
                            buttonPrimaryColor: DynamicColors.buttonColor,
                            buttonSecondaryColor: DynamicColors.buttonColor,
                            color: DynamicColors.whiteColor,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 10),
                              child: ListView.separated(
                                itemCount: coinsBreakdown.length,
                                itemBuilder: (BuildContext context, index) {
                                  return Text(
                                    coinsBreakdown[index],
                                    style: skranjiRegular(
                                        color: DynamicColors.buttonColor,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w100),
                                  );
                                },
                                separatorBuilder: (context, indexx) {
                                  return SizedBox(
                                    height: 5,
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Earn Coins",
                              style: skranjiRegular(fontSize: 13),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            CustomContainer(
                              width: double.infinity,
                              // height: Utils.height(context) * 0.2,
                              buttonPrimaryColor: DynamicColors.buttonColor,
                              buttonSecondaryColor: DynamicColors.buttonColor,
                              color: DynamicColors.whiteColor,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "• 200 Coins for creating account",
                                      style: skranjiRegular(
                                          color: DynamicColors.buttonColor,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w100),
                                    ),
                                    Text(
                                      "• 20 Coins for passing a mini quiz",
                                      style: skranjiRegular(
                                          color: DynamicColors.buttonColor,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w100),
                                    ),
                                    Text(
                                      "• 20 Coins for passing a quest",
                                      style: skranjiRegular(
                                          color: DynamicColors.buttonColor,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w100),
                                    ),
                                    Text(
                                      "• Various Coins earned for badges",
                                      style: skranjiRegular(
                                          color: DynamicColors.buttonColor,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w100),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Spend Coins",
                              style: skranjiRegular(fontSize: 13),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            CustomContainer(
                              width: double.infinity,
                              // height: Utils.height(context) * 0.2,
                              buttonPrimaryColor: DynamicColors.buttonColor,
                              buttonSecondaryColor: DynamicColors.buttonColor,
                              color: DynamicColors.whiteColor,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "• 10 Coins to enter a stage",
                                      style: skranjiRegular(
                                          color: DynamicColors.buttonColor,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w100),
                                    ),
                                    Text(
                                      "• 10 Coins to enter a challenge",
                                      style: skranjiRegular(
                                          color: DynamicColors.buttonColor,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w100),
                                    ),
                                    Text(
                                      "• 10 Coins to enter a quest",
                                      style: skranjiRegular(
                                          color: DynamicColors.buttonColor,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w100),
                                    ),
                                  ],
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "Transaction History",
                        style: skranjiRegular(),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Total coins earned",
                              style: skranjiRegular(fontSize: 13),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            CustomContainer(
                              width: 100,
                              buttonPrimaryColor: DynamicColors.buttonColor,
                              buttonSecondaryColor: DynamicColors.buttonColor,
                              color: DynamicColors.whiteColor,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 15, horizontal: 10),
                                child: Text(
                                  "$earnedCoins coins",
                                  style: skranjiRegular(
                                      color: DynamicColors.buttonColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w100),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  // PagedListView<int, dynamic>(
                  //   physics: NeverScrollableScrollPhysics(),
                  //   shrinkWrap: true,
                  //   pagingController: controller.pagingController,
                  //   builderDelegate: PagedChildBuilderDelegate<dynamic>(
                  //     itemBuilder: (context, item, index) {
                  //       TransactionHistoryData data =
                  //           controller.transactionHistoryModel!.data!.data![index];
                  //       return TransitionHistoryItemWidget(data);
                  //     },
                  //   ),
                  // ),
                  // NotificationListener<ScrollNotification>(
                  //   onNotification: (scrollInfo) {
                  //     // Adding a buffer (200.0 pixels) for loading before reaching the end
                  //     if (!controller.isLoading.value &&
                  //         controller.hasMoreItems.value &&
                  //         scrollInfo.metrics.pixels >=
                  //             scrollInfo.metrics.maxScrollExtent - 200.0) {
                  //       print("Reached end of list, loading more items...");
                  //       controller.fetchPage();
                  //     }
                  //     return false;
                  //   },
                  //   child: Obx(
                  //     () => ListView.builder(
                  //       physics: NeverScrollableScrollPhysics(),
                  //       shrinkWrap: true,
                  //       itemCount: controller.transactionHistoryModel.value.data
                  //               ?.data?.length ??
                  //           0 +
                  //               (controller.hasMoreItems.value
                  //                   ? 1
                  //                   : 0), // 1 extra for loader
                  //       itemBuilder: (context, index) {
                  //         if (index ==
                  //             controller.transactionHistoryModel.value.data?.data
                  //                 ?.length) {
                  //           // Show loading indicator at the bottom if more items are to load
                  //           return Center(child: CircularProgressIndicator());
                  //         }

                  //         final TransactionHistoryData data = controller
                  //             .transactionHistoryModel.value.data!.data![index];
                  //         return TransitionHistoryItemWidget(data);
                  //       },
                  //     ),
                  //   ),
                  // ),
                  Obx(
                    () => ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      // controller: controller
                      //     .scrollController, // Attach the scroll controller here
                      itemCount: controller.transactionHistoryModel.value.data
                              ?.data?.length ??
                          0 + (controller.hasMoreItems.value ? 1 : 0),
                      itemBuilder: (context, index) {
                        // print(controller
                        //     .transactionHistoryModel.value.data?.data?.length);
                        if (index ==
                            controller.transactionHistoryModel.value.data?.data
                                ?.length) {
                          return Center(child: CircularProgressIndicator());
                        }
                        final TransactionHistoryData? data = controller
                            .transactionHistoryModel.value.data?.data?[index];
                        return TransitionHistoryItemWidget(data!);
                      },
                    ),
                  ),
                  // ListView.builder(
                  //     controller: controller.scrollController,
                  //     shrinkWrap: true,
                  //     padding: EdgeInsets.zero,
                  //     itemCount:
                  //         controller.transactionHistoryModel!.data!.data!.length,
                  //     physics: NeverScrollableScrollPhysics(),
                  //     itemBuilder: (context, index) {
                  //       TransactionHistoryData data =
                  //           controller.transactionHistoryModel!.data!.data![index];
                  //       if (index <
                  //           controller
                  //               .transactionHistoryModel!.data!.data!.length) {
                  //         return TransitionHistoryItemWidget(data);
                  //       } else if (controller.isLoading.value) {
                  //         Center(
                  //           child: CircularProgressIndicator(),
                  //         );
                  //       } else {
                  //         return controller.fetchPage();
                  //       }
                  //     }),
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

class TransitionHistoryItemWidget extends StatelessWidget {
  TransitionHistoryItemWidget(this.data, {super.key});

  TransactionHistoryData data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: CustomContainer(
        width: double.infinity,
        buttonPrimaryColor: DynamicColors.buttonColor,
        buttonSecondaryColor: DynamicColors.buttonColor,
        color: DynamicColors.whiteColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Transaction Type",
                    style: skranjiRegular(
                        color: DynamicColors.buttonColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w100),
                  ),
                  Spacer(),
                  data.badgeId == 0
                      ? Text(
                          data.transactionTypeLabel?.capitalizeFirst ?? "",
                          style: skranjiRegular(
                              color: DynamicColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w100),
                        )
                      : Flexible(
                          child: Text(
                            "${data.badgesHistoryData?.goalName} (Badge)",
                            style: skranjiRegular(
                                color: DynamicColors.buttonColor,
                                fontSize: 14,
                                fontWeight: FontWeight.w100),
                            textAlign: TextAlign.right,
                          ),
                        ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Text(
                    "Coins:",
                    style: skranjiRegular(
                        color: DynamicColors.buttonColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w100),
                  ),
                  Spacer(),
                  Text(
                    "${data.amount}",
                    style: skranjiRegular(
                        color: DynamicColors.buttonColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w100),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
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
                    DateFormat("MMM dd, yyyy, hh:mm a")
                        .format(data.createdAt ?? DateTime.now()),
                    style: skranjiRegular(
                        color: DynamicColors.buttonColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w100),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
