import 'package:sharkSkills/Components/Color.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:sharkSkills/Components/TextStyle.dart';

class LoaderClass extends StatelessWidget {
  LoaderClass({this.colorOne, this.colorTwo});
  final Color? colorOne;
  final Color? colorTwo;

  @override
  Widget build(BuildContext context) {
    return SpinKitFoldingCube(
      itemBuilder: (BuildContext context, int index) {
        return DecoratedBox(
          decoration: BoxDecoration(
            color: index.isEven
                ? colorOne ?? DynamicColors.primaryColor
                : colorTwo ?? DynamicColors.primaryColor.withOpacity(0.5),
          ),
        );
      },
    );
  }
}

showLoading() {
  return BotToast.showCustomLoading(
      toastBuilder: (_) => Center(
              child: LoaderClass(
            colorOne: DynamicColors.primaryColor,
            colorTwo: DynamicColors.primaryColor.withOpacity(0.5),
          )),
      animationDuration: Duration(milliseconds: 300));
}


class EmptyData extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return Text("No Data",style: josefRegular(fontSize: 25),);
  }
}

