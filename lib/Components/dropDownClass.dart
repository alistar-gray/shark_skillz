// ignore_for_file: file_names, prefer_const_literals_to_create_immutables, prefer_const_constructors
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class DropDownClass extends StatelessWidget {
  final String? _hint;
  List? finalList = [];
  final String? _validationError;
  final String? _initialValue;
  final Widget? _suffixWidget;
  final EdgeInsets? _contentPadding;
  final TextStyle? _style;

  List? get list => finalList;
  final dynamic Function(dynamic)? _listener;

  DropDownClass({
    super.key,
    List? list,
    TextStyle? style,
    required String? hint,
    String? initialValue,
    IconData? suffixIcon,
    Widget? icon,
    Widget? suffixWidget,
    EdgeInsets? contentPadding,
    Color? dropDownColor,
    Color? hintColor,
    Color? textColor,
    required String? validationError,
    Color? backgroundColor,
    bool? border = false,
    dynamic Function(dynamic)? listener,
  })  : finalList = list,
        _hint = hint,
        _initialValue = initialValue,
        _style = style,
        _suffixWidget = suffixWidget,
        _validationError = validationError,
        _contentPadding = contentPadding,
        _listener = listener;

  final GlobalKey _dropdownButtonKey = GlobalKey();

  void openDropdown() {
    GestureDetector? detector;
    void searchForGestureDetector(BuildContext element) {
      element.visitChildElements((element) {
        if (element.widget is GestureDetector) {
          detector = element.widget as GestureDetector;
          return;
        } else {
          if (detector == null) {
            searchForGestureDetector(element);
          }
        }

        return;
      });
    }

    if (detector == null) {
      searchForGestureDetector(_dropdownButtonKey.currentContext!);
    }
    assert(detector != null);

    detector!.onTap!();
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButtonFormField<String>(
        key: _dropdownButtonKey,
        value: _initialValue,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        dropdownColor: DynamicColors.primaryColorDark,
        onTap: (){
            FocusScope.of(context).unfocus();


        },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please select ${_validationError!.toLowerCase()}";
          }
          return null;
        },
        decoration: InputDecoration(

          suffixIcon: _suffixWidget == null
              ? null
              : GestureDetector(
                  onTap: () {
                    openDropdown();
                  },
                  child: _suffixWidget),
          contentPadding:
              _contentPadding ?? EdgeInsets.only(left: 20, right: 5),
          border: UnderlineInputBorder(
              borderSide:
                  BorderSide(color: DynamicColors.primaryColor, width: 2)),
          focusedBorder: UnderlineInputBorder(
              borderSide:
                  BorderSide(color: DynamicColors.primaryColor, width: 2)),
          enabledBorder: UnderlineInputBorder(
              borderSide:
                  BorderSide(color: DynamicColors.primaryColor, width: 1)),
        ),
        style: skranjiRegular(
          color: DynamicColors.textColor,
          fontWeight: FontWeight.w300,
        ),
        isExpanded: true,
        // icon: _icon ??
        //     Icon(
        //       _suffixIcon ?? Entypo.arrow_combo,
        //       color: Colors.black87,
        //       size: 15,
        //     ),
        hint: Text(_hint!,
            style: skranjiRegular(
              fontSize: 15,
              color: DynamicColors.accentColor.withOpacity(0.5),
              fontWeight: FontWeight.w300,
            )),
        items: list!.map((item) {
          return DropdownMenuItem<String>(
              value: item,
              child: Text(item,
                  style: _style ??
                      skranjiRegular(
                        fontSize: 15,
                        color: DynamicColors.textColor,
                        fontWeight: FontWeight.w300,
                      )));
        }).toList(),
        onChanged: (value) {
          if (_listener != null) _listener!.call(value);
        },
      ),
    );
  }
}
