import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:flutter/material.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

void alertMethod(
    {context,
    contentWidget,
    double fontSize = 25,
    childrenData,
    click,
    buttonText,
    titleText,
    theme}) {
  Alert(
      context: context,
      title: titleText,
      closeIcon: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Icon(
            Icons.clear,
            color: Colors.white,
          )),
      content: contentWidget ??
          Column(
            children: childrenData,
          ),
      style: AlertStyle(
        titleStyle: skranjiRegular(
            fontSize: fontSize, color: theme, fontWeight: FontWeight.w200),
        backgroundColor: DynamicColors.black,
        overlayColor: Colors.black,
        animationDuration: Duration(milliseconds: 400),
        animationType: AnimationType.fromTop,
        alertAlignment: Alignment.center,
      ),
      buttons: [
        DialogButton(
          color: theme,
          onPressed: click,
          child: Text(
            buttonText,
            style:
                TextStyle(color: DynamicColors.primaryColorDark, fontSize: 20),
          ),
        )
      ]).show();
}

void alertCustomMethod(context,
    {childrenData,
    click,
    click2,
    closeClick,
    buttonText,
    buttonText2,
    onWillPopActive = false,
    double fontSize = 20,
    String? titleText,
    theme}) {
  Alert(
      context: context,
      title: titleText,
      onWillPopActive: onWillPopActive,
      // type: AlertType.warning,
      closeIcon: GestureDetector(
          onTap: closeClick,
          child: Icon(
            Icons.clear,
            color: Colors.black87,
          )),
      content: childrenData == null
          ? Container()
          : Column(
              children: childrenData,
            ),
      style: AlertStyle(
        titleStyle: skranjiRegular(
            fontSize: fontSize, color: theme, fontWeight: FontWeight.w200),
        backgroundColor: DynamicColors.whiteColor,
        animationDuration: Duration(milliseconds: 400),
        animationType: AnimationType.fromTop,
        alertAlignment: Alignment.center,
      ),
      buttons: [
        DialogButton(
          color: theme,
          onPressed: click,
          child: Text(
            buttonText,
            style: TextStyle(color: DynamicColors.whiteColor, fontSize: 20),
          ),
        ),
        DialogButton(
          color: theme,
          onPressed: click2,
          child: Text(
            buttonText2,
            style: TextStyle(color: DynamicColors.whiteColor, fontSize: 20),
          ),
        )
      ]).show();
}

void alertButtonMethod(context,
    {childrenData,
    click,
    click2,
    closeClick,
    buttonText,
    buttonText2,
    double fontSize = 20,
    String? titleText,
    theme}) {
  Alert(
    context: context,
    title: titleText,
    onWillPopActive: false,
    closeIcon: SizedBox.shrink(),
    content: childrenData == null
        ? Container()
        : Column(
            children: childrenData,
          ),
    style: AlertStyle(
        titleStyle: josefRegular(
            fontSize: fontSize, color: theme, fontWeight: FontWeight.w200),
        backgroundColor: DynamicColors.whiteColor,
        animationDuration: Duration(milliseconds: 400),
        animationType: AnimationType.fromTop,
        alertAlignment: Alignment.center,
        isButtonVisible: false),
  ).show();
}

notAvailableFeature(context, {VoidCallback? onTap}) {
  Alert(
    onWillPopActive: true,
    context: context,
    title: "This feature is not available for guest users",
    closeIcon: SizedBox.shrink(),
    content: Column(
      children: [
        SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            children: [
              CustomContainer(
                color: DynamicColors.accentColor,
                buttonSecondaryColor: DynamicColors.accentColor,
                buttonPrimaryColor: DynamicColors.accentColor,
                onTap: onTap,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
                borderColor: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                child: Text(
                  "Back",
                  style: skranjiBold(color: DynamicColors.black, fontSize: 15),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              CustomButton(
                text: "Sign Up",
                isLong: true,
                onTap: () {
                  Get.offAllNamed(Routes.signUpScreen);
                },
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                borderColor: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                style: skranjiBold(
                    color: DynamicColors.buttonSecondaryColor, fontSize: 15),
              ),
            ],
          ),
        ),
      ],
    ),
    style: AlertStyle(
        titleStyle:
            josefRegular(color: Colors.black, fontWeight: FontWeight.w200),
        backgroundColor: DynamicColors.whiteColor,
        animationDuration: Duration(milliseconds: 400),
        animationType: AnimationType.fromTop,
        alertAlignment: Alignment.center,
        isButtonVisible: false,
        isOverlayTapDismiss: false),
  ).show();
}

welcomeAlert(context,
    {VoidCallback? onTap,
    String? title,
    String? heading,
    String? description,
    String? buttonText,
    bool isButton = true,
    bool backIcon = false}) {
  Alert(
    onWillPopActive: true,
    context: context,
    // title: "This feature is not available for guest users",
    closeIcon: SizedBox.shrink(),

    content: Container(
      width: Utils.width(context),
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(colors: [
            DynamicColors.secondaryColor,
            DynamicColors.primaryColor,
          ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
      child: Column(
        children: [
          SizedBox(
            height: 10,
          ),
          Stack(
            children: [
              Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                    "assets/gifs/jumping.gif",
                    height: 150,
                  )),
              if (backIcon == true)
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(
                        Icons.close,
                        color: Colors.white,
                      )),
                )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            title ?? "",
            textAlign: TextAlign.center,
            style: skranjiBold(color: Colors.white),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            description ?? "",
            textAlign: TextAlign.center,
            style: skranjiRegular(color: Colors.white, fontSize: 13),
          ),
          SizedBox(
            height: 10,
          ),
          isButton == false
              ? SizedBox.shrink()
              : CustomButton(
                  text: buttonText ?? "",
                  isLong: true,
                  onTap: () {
                    Get.back();
                  },
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                  borderColor: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  style: skranjiBold(
                      color: DynamicColors.buttonSecondaryColor, fontSize: 15),
                ),
          SizedBox(
            height: 5,
          ),
        ],
      ),
    ),

    style: AlertStyle(
        titleStyle:
            josefRegular(color: Colors.black, fontWeight: FontWeight.w200),
        backgroundColor: Colors.transparent,
        alertPadding: EdgeInsets.zero,
        constraints: BoxConstraints(
            maxWidth: Utils.width(context), minWidth: Utils.width(context)),
        alertBorder: Border.all(color: Colors.transparent),
        animationDuration: Duration(milliseconds: 400),
        animationType: AnimationType.fromTop,
        alertAlignment: Alignment.center,
        isButtonVisible: false,
        isOverlayTapDismiss: false),
  ).show();
}

dashboardAlert(context, {VoidCallback? onTap, bool isOcean = false}) {
  Alert(
    onWillPopActive: true,
    context: context,
    // title: "This feature is not available for guest users",
    closeIcon: SizedBox.shrink(),

    content: Container(
      width: Utils.width(context),
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(colors: [
            DynamicColors.secondaryColor,
            DynamicColors.primaryColor,
          ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
      child: Column(
        children: [
          SizedBox(
            height: 10,
          ),
          Image.asset(
            "assets/gifs/jumping.gif",
            height: 150,
          ),
          isOcean == true
              ? Column(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Welcome to",
                      style: skranjiRegular(color: Colors.white),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      "Ocean!",
                      style: skranjiBold(color: Colors.white),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      oceanString,
                      textAlign: TextAlign.center,
                      style: skranjiRegular(color: Colors.white, fontSize: 13),
                    ),
                  ],
                )
              : Text(
                  dashboardString,
                  textAlign: TextAlign.center,
                  style: skranjiRegular(color: Colors.white, fontSize: 13),
                ),
          SizedBox(
            height: 10,
          ),
          CustomButton(
            text: "lets get started ",
            isLong: true,
            onTap: () {
              Get.back();
              if (isOcean == true) {
                dashboardAlert(context, onTap: () {
                  Get.back();
                }, isOcean: false);
              }
            },
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            borderColor: Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            style: skranjiBold(
                color: DynamicColors.buttonSecondaryColor, fontSize: 15),
          ),
        ],
      ),
    ),

    style: AlertStyle(
        titleStyle:
            josefRegular(color: Colors.black, fontWeight: FontWeight.w200),
        backgroundColor: Colors.transparent,
        alertPadding: EdgeInsets.zero,
        constraints: BoxConstraints(
            maxWidth: Utils.width(context), minWidth: Utils.width(context)),
        alertBorder: Border.all(color: Colors.transparent),
        animationDuration: Duration(milliseconds: 400),
        animationType: AnimationType.fromTop,
        alertAlignment: Alignment.center,
        isButtonVisible: false,
        isOverlayTapDismiss: false),
  ).show();
}

const String oceanString =
    "Here, you'll find a vast sea of knowledge waiting for you. Dive into different Oceans to learn the skills that truly matter. Each Ocean offers at least 15 stages, and you can start exploring any stage for just 10 SharkCoins. If you answer 4 or more questions correct throughout the stage you earn 20 coin as a reward. Ready to make a splash? Let's get started!";

const String dashboardString =
    "Dive deep into the ocean of knowledge with skillz that will transform you into a real-world shark! From mastering business and finance to navigating the seas of crypto and A.I., our app equips you with the tools to succeed. Ready to become the next Elon Musk? Your journey starts here!";

const String challengeStringTitle =
    "The Challenge section is where you can test your skills against other users!";
const String challengeStringDescription =
    "Enter a challenge anytime for just 10 coins. Each challenge consists of 2 minutes of multiple-choice questions. How many questions can you get correct in two minutes? Post your scores on the leaderboard and see how you stack up against others. Are you ready to take on the challenge?";
const String questStringTitle =
    "The Quest section is where you embark on exciting adventures!";
const String questStringDescription =
    "A quest comprises of 10 multiple choice questions. Get more than 8 questions correct and you unlock the next level and gain a 20 coin reward. Each ocean has three quests: easy, medium, and hard. Start with the easy quest, and once you pass, unlock the medium quest. Successfully complete the medium quest to unlock the hard quest. Finish all three quests in an ocean to earn a badge as a reward for your achievements!";
const String walletStringTitle = "Wallet section";
const String walletStringDescription =
    "In the Wallet section, you can purchase SharkCoins and check your purchase history. In the Profile section, you can check your streak, badges, and progress in each ocean.";

const String loremIpsumString =
    "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s,Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, \n\nLorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s,\n\nLorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s,Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s,";
const String loremIpsumString2 =
    "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s,Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s,Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s,\n\nLorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s,Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s,";
