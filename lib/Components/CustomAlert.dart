import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:flutter/material.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

void alertMethod({context,contentWidget,double fontSize = 25, childrenData, click, buttonText, titleText, theme}) {
  Alert(

      context: context,
      title: titleText,
      closeIcon: GestureDetector(
          onTap: (){
            Get.back();
          },
          child: Icon(
            Icons.clear,
            color: Colors.white,
          )),
    content:contentWidget?? Column(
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
    double fontSize = 20,
    String? titleText,
    theme}) {
  Alert(

      context: context,
      title: titleText,
      onWillPopActive: false,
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
        backgroundColor: DynamicColors.primaryColorDark,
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
        ),
        DialogButton(
          color: theme,
          onPressed: click2,
          child: Text(
            buttonText2,
            style:
                TextStyle(color: DynamicColors.primaryColorDark, fontSize: 20),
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
        isButtonVisible: false
      ),

     ).show();
}

 notAvailableFeature(context,{VoidCallback? onTap}){
  Alert(
    onWillPopActive: true,
    context: context,
    title: "This feature is not available for guest users",
    closeIcon: SizedBox.shrink(),

    content: Column(
      children: [
        SizedBox(height: 20,),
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
                child: Text("Back",style: skranjiBold(
                    color: DynamicColors.black,
                    fontSize: 15),),


              ),
              SizedBox(width: 10,),
              CustomButton(
                text: "Sign Up",
                isLong: true,
                onTap: () {
                  Api.singleton.sp.write("guest", false);
                  Get.offAllNamed(Routes.selectionScreen);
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
        titleStyle: josefRegular( color: Colors.black, fontWeight: FontWeight.w200),
        backgroundColor: DynamicColors.whiteColor,

        animationDuration: Duration(milliseconds: 400),
        animationType: AnimationType.fromTop,
        alertAlignment: Alignment.center,
        isButtonVisible: false,

      isOverlayTapDismiss: false
    ),

  ).show();
}
