
// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_location_picker/map_location_picker.dart';
import 'package:sharkSkills/Components/Color.dart';


class MapLocation extends StatelessWidget {
  MapLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: ColorScheme.light(
          primary: DynamicColors.primaryColorDark, // header background color
          onPrimary: DynamicColors.primaryColor, // header text color
          onSurface: DynamicColors.textColor, // body text color
        ),
        textSelectionTheme: TextSelectionThemeData(
          selectionHandleColor: DynamicColors.primaryColorDark,
          cursorColor: DynamicColors.primaryColorDark,
          selectionColor: DynamicColors.primaryColorDark,
        ),
      ),
      child: MapLocationPicker(
        minMaxZoomPreference: MinMaxZoomPreference(0, 16),
        //showBackButton: false,
        currentLatLng: LatLng(40.7127753,-74.0059728),
        topCardColor: DynamicColors.primaryColor,
        bottomCardColor: DynamicColors.primaryColor,
        backButton: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back_ios_sharp,
            color: DynamicColors.borderGrey,
          ),
        ),
        apiKey: "AIzaSyC_-hLFYGAJC_IBMnFBKZLq2IS1qr7tJgQ",
        onNext: (GeocodingResult? result) {
          if (result != null) {
            // controller.locationController.text = result.formattedAddress ?? "";
            // controller.latitude = result.geometry.location.lat;
            // controller.longitude = result.geometry.location.lng;
          }
          Get.back();
        },
        onSuggestionSelected: (PlacesDetailsResponse? result) {
          // controller.locationController.text =
          //     result!.result.formattedAddress ?? "";
          // controller.latitude = result.result.geometry!.location.lat;
          // controller.longitude = result.result.geometry!.location.lng;
        },
      ),
    );
  }
}


