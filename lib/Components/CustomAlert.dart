import 'package:bot_toast/bot_toast.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:flutter/material.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Components/videoComponent.dart';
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
                  // Api.singleton.sp.write("guest", false);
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

void animationsAlert(
    {required BuildContext context,
    required Function()? onPressed,
    bool fromStage = false,
    bool fromQuest = false,
    bool fromChallenge = false,
    bool isCorrect = false,
    String? level,
    required int? answerId,
    int? stageId}) {
  if (answerId == null) {
    BotToast.showText(text: "Please select any answer");
    return;
  }

  String? gifPath = determineGifPath(
    fromStage: fromStage,
    fromQuest: fromQuest,
    fromChallenge: fromChallenge,
    isCorrect: isCorrect,
    level: level,
    stageId: stageId,
  );

  // if (fromStage) {
  //   if (id >= 1 && id <= 3) {
  //     if (isCorrect) {
  //       gifPath = "assets/gifs/rotation1.gif";
  //     } else {
  //       gifPath = "assets/gifs/rotation2.gif";
  //     }
  //   } else if (id >= 4 && id <= 5) {
  //     if (isCorrect) {
  //       gifPath = "assets/gifs/rotation3.gif";
  //     } else {
  //       gifPath = "assets/gifs/rotation4.gif";
  //     }
  //   } else if (id >= 6 && id <= 8) {
  //     if (isCorrect) {
  //       gifPath = "assets/gifs/rotation5.gif";
  //     } else {
  //       gifPath = "assets/gifs/rotation6.gif";
  //     }
  //   } else if (id >= 9 && id <= 10) {
  //     if (isCorrect) {
  //       gifPath = "assets/gifs/rotation7.gif";
  //     } else {
  //       gifPath = "assets/gifs/rotation8.gif";
  //     }
  //   } else if (id >= 11 && id <= 13) {
  //     if (isCorrect) {
  //       gifPath = "assets/gifs/rotation9.gif";
  //     } else {
  //       gifPath = "assets/gifs/rotation10.gif";
  //     }
  //   } else if (id >= 14 && id <= 15) {
  //     if (isCorrect) {
  //       gifPath = "assets/gifs/rotation11.gif";
  //     } else {
  //       gifPath = "assets/gifs/rotation12.gif";
  //     }
  //   } else {
  //     gifPath = "assets/gifs/rotation.gif";
  //   }
  // } else if (fromQuest) {
  //   if (isEasy) {
  //     if (isCorrect) {
  //       gifPath = "assets/gifs/rotation13.gif";
  //     } else {
  //       gifPath = "assets/gifs/rotation14.gif";
  //     }
  //   } else if (isMedium) {
  //     if (isCorrect) {
  //       gifPath = "assets/gifs/rotation15.gif";
  //     } else {
  //       gifPath = "assets/gifs/rotation16.gif";
  //     }
  //   } else if (isHard) {
  //     if (isCorrect) {
  //       gifPath = "assets/gifs/rotation17.gif";
  //     } else {
  //       gifPath = "assets/gifs/rotation18.gif";
  //     }
  //   } else {
  //     gifPath = "assets/gifs/rotation.gif";
  //   }
  // } else if (fromChallenge) {
  //   gifPath = "assets/gifs/rotation19.gif";
  // } else {
  //   gifPath = "assets/gifs/rotation.gif";
  // }

  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Colors.transparent,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isCorrect
                  ? "Great job! That's the correct answer!"
                  : "Oops, that's not the correct answer.",
              style: TextStyle(
                fontSize: 25,
                color: Colors.white,
                fontWeight: FontWeight.w100,
                fontFamily: 'josefRegular',
                shadows: [
                  Shadow(
                    offset: Offset(2.0, 2.0),
                    blurRadius: 4.0,
                    color: Colors.black54,
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            Image.asset(gifPath!),
            SizedBox(height: 20),
            SizedBox(
              width: Utils.width(context),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  backgroundColor: DynamicColors.buttonSecondaryColor,
                ),
                onPressed: () {
                  onPressed?.call();
                },
                child: Text(
                  "Yes",
                  style:
                      TextStyle(color: DynamicColors.whiteColor, fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

String? determineGifPath({
  required bool fromStage,
  required bool fromQuest,
  required bool fromChallenge,
  required bool isCorrect,
  String? level,
  required int? stageId,
}) {
  if (fromStage) {
    if (stageId == null) return "assets/gifs/rotation.gif";
    if (stageId >= 1 && stageId <= 3) {
      return isCorrect
          ? "assets/gifs/rotation1.gif"
          : "assets/gifs/rotation2.gif";
    } else if (stageId >= 4 && stageId <= 5) {
      return isCorrect
          ? "assets/gifs/rotation3.gif"
          : "assets/gifs/rotation4.gif";
    } else if (stageId >= 6 && stageId <= 8) {
      return isCorrect
          ? "assets/gifs/rotation5.gif"
          : "assets/gifs/rotation6.gif";
    } else if (stageId >= 9 && stageId <= 10) {
      return isCorrect
          ? "assets/gifs/rotation7.gif"
          : "assets/gifs/rotation8.gif";
    } else if (stageId >= 11 && stageId <= 13) {
      return isCorrect
          ? "assets/gifs/rotation9.gif"
          : "assets/gifs/rotation10.gif";
    } else if (stageId >= 14 && stageId <= 15) {
      return isCorrect
          ? "assets/gifs/rotation11.gif"
          : "assets/gifs/rotation12.gif";
    } else {
      return "assets/gifs/rotation.gif";
    }
  } else if (fromQuest) {
    if (level == "easy") {
      return isCorrect
          ? "assets/gifs/rotation13.gif"
          : "assets/gifs/rotation14.gif";
    } else if (level == "medium") {
      return isCorrect
          ? "assets/gifs/rotation15.gif"
          : "assets/gifs/rotation16.gif";
    } else if (level == "hard") {
      return isCorrect
          ? "assets/gifs/rotation17.gif"
          : "assets/gifs/rotation18.gif";
    } else {
      return "assets/gifs/rotation.gif";
    }
  } else if (fromChallenge) {
    return "assets/gifs/rotation19.gif";
  } else {
    return "assets/gifs/rotation.gif";
  }
}

const String oceanString =
    "Here you'll find a vast sea of knowledge waiting for you.If you answer 4 or more questions correct throughout the stage you earn 20 shark coins as a reward as well as unlocking the next stage.";

const String dashboardString =
    "Dive deep into the ocean of knowledge with skillz that will transform you into a real-world shark! From mastering business and finance to navigating the seas of crypto and AI, our app equips you with the tools to succeed. Ready to become the next Elon Musk? Your journey starts here!";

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
