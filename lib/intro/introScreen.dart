import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

class IntroScreen extends StatelessWidget {
  IntroScreen({super.key});
  final RxInt index = 0.obs;
  final CarouselSliderController controller = CarouselSliderController();

  List<CarouselDetails> list = [
    CarouselDetails(key:0,image: "assets/introShark.png", title: "Test your knowledge", description: "Highly engaged, educational and inspiring"),
    CarouselDetails(key:1,image: "assets/introShark.png", title: "Compete with others", description: "Highly engaged, educational and inspiring"),
    CarouselDetails(key:2,image: "assets/introShark.png", title: "Test your knowledge", description: "Highly engaged, educational and inspiring"),
  ];
  @override
  Widget build(BuildContext context) {
    return Container(height: Utils.height(context),
      width: Utils.width(context),
      decoration: BoxDecoration(
          image: DecorationImage(fit: BoxFit.cover,
              image: Svg("assets/background.svg")
          )
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
          actions: [
            CustomButton(
              text: "Skip",
              isLong: false,
              onTap: () {
                Get.offAllNamed(Routes.selectionScreen);
              },
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 30),
              borderColor: Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              style: skranjiBold(
                  color: DynamicColors.buttonSecondaryColor, fontSize: 15),
            ),
            SizedBox(width: 10,)
          ],
        ),
         bottomNavigationBar: SizedBox(
          height: kBottomNavigationBarHeight + 30,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: CustomButton(
                    text: "Continue",
                    isLong: true,
                    onTap: () {
                      if (index.value == 2) {
                        Api.singleton.sp.write("isIntro",true);
                        Get.offAllNamed(Routes.selectionScreen);
                      } else {
                        index.value = index.value + 1;
                        controller.nextPage();
                      }
                    },
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                    borderColor: Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    style: skranjiBold(
                        color: DynamicColors.buttonSecondaryColor, fontSize: 15),
                  ),
                )),

          ),
        ),
        body: Stack(
          children: [
            CarouselSlider.builder(
                carouselController: controller,
                itemCount: list.length,
                itemBuilder: (BuildContext context, int index,
                    int pageViewIndex) =>
                    IntroPage(
                      image: list[index].image,
                      heading: list[index].title,
                      text: list[index].description,
                    ),
                options: CarouselOptions(
                  height: Utils.height(context),
                  initialPage: 0,
                  enableInfiniteScroll: false,
                  reverse: false,
                  autoPlay: false,
                  autoPlayInterval: Duration(seconds: 3),
                  autoPlayAnimationDuration:
                  Duration(milliseconds: 800),
                  autoPlayCurve: Curves.fastOutSlowIn,
                  enlargeCenterPage: false,
                  aspectRatio: 16 / 9,
                  viewportFraction: 1,
                  onPageChanged: (value, reason) {
                    index.value = value;
                  },
                  scrollDirection: Axis.horizontal,
                )),
            Align(
                alignment: Alignment.bottomCenter,
                child: Obx(() {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:list
                        .map((entry) {
                      return Container(
                        width: 8.0,
                        height: 8.0,
                        margin: EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 4.0),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: (Theme
                                .of(context)
                                .brightness ==
                                Brightness.dark
                                ? Colors.grey
                                : DynamicColors.buttonSecondaryColor)
                                .withOpacity(
                                index.value == entry.key
                                    ? 0.9
                                    : 0.4)),
                      );
                    }).toList(),
                  );
                })),
          ],
        ),

      ),
    );
  }
}
class IntroPage extends StatelessWidget {
  const IntroPage({
    super.key,
    required this.heading,
    required this.text,
    required this.image,
  });
  final String heading;
  final String text;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 50,
          ),
          Image.asset(image, height: Utils.height(context) / 3),
          SizedBox(
            height: 50,
          ),
          Text(
            heading,
            style: skranjiBold(
                color: DynamicColors.whiteColor,
                fontWeight: FontWeight.w500,
                fontSize: 22),
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            text,

            style: skranjiRegular(
                color: DynamicColors.whiteColor,
                fontWeight: FontWeight.w500,
                fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}


class CarouselDetails{int key;
String title;
String image;
String description;

CarouselDetails({
  required this.title,
  required this.key,
  required this.image,
  required this.description,
});
}
