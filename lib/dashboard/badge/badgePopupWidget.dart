import 'dart:math';
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;

import 'package:get/get.dart';

import '../../Components/Buttons.dart';
import '../../Components/Color.dart';
import '../../Components/TextStyle.dart';
import '../../Components/utils.dart';

class BadgePopup extends StatefulWidget {
  final String title; // Badge title
  final String img;

  const BadgePopup({
    Key? key,
    required this.img,
    required this.title,
  }) : super(key: key);

  @override
  State<BadgePopup> createState() => _BadgePopupState();
}

class _BadgePopupState extends State<BadgePopup> with TickerProviderStateMixin {
  final AudioPlayer audioPlayer = AudioPlayer();

  ////
  late ConfettiController _controllerCenter;
  late ConfettiController _controllerCenterRight;
  late ConfettiController _controllerCenterLeft;
  late ConfettiController _controllerTopCenter;
  late ConfettiController _controllerBottomCenter;

  ///
  late AnimationController _scaleController;
  late AnimationController _rotationController;
  late Animation<double> _scaleAnimation; // Zoom-in animation
  late Animation<double> _rotationAnimation; // Rotation animation

  @override
  void initState() {
    super.initState();
    _controllerCenter =
        ConfettiController(duration: const Duration(seconds: 10));
    _controllerCenterRight =
        ConfettiController(duration: const Duration(seconds: 10));
    _controllerCenterLeft =
        ConfettiController(duration: const Duration(seconds: 10));
    _controllerTopCenter =
        ConfettiController(duration: const Duration(seconds: 10));
    _controllerBottomCenter =
        ConfettiController(duration: const Duration(seconds: 10));
    // Scale animation for zoom-in effect
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOut),
    );

    // Rotation animation for continuous rotation of SVG
    _rotationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _rotationAnimation =
        Tween<double>(begin: 0.0, end: 2 * 3.141592653589793).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.linear),
    );

    // Start both animations
    _scaleController.forward();
    _rotationController.repeat();
  }

  Path drawStar(Size size) {
    // Method to convert degrees to radians
    double degToRad(double deg) => deg * (pi / 180.0);

    const numberOfPoints = 5;
    final halfWidth = size.width / 2;
    final externalRadius = halfWidth;
    final internalRadius = halfWidth / 2.5;
    final degreesPerStep = degToRad(360 / numberOfPoints);
    final halfDegreesPerStep = degreesPerStep / 2;
    final path = Path();
    final fullAngle = degToRad(360);
    path.moveTo(size.width, halfWidth);

    for (double step = 0; step < fullAngle; step += degreesPerStep) {
      path.lineTo(halfWidth + externalRadius * cos(step),
          halfWidth + externalRadius * sin(step));
      path.lineTo(halfWidth + internalRadius * cos(step + halfDegreesPerStep),
          halfWidth + internalRadius * sin(step + halfDegreesPerStep));
    }
    path.close();
    return path;
  }

  @override
  void dispose() {
    _scaleController.dispose(); // Dispose of the scale animation controller
    _rotationController
        .dispose(); // Dispose of the rotation animation controller

    _controllerCenter.dispose();
    _controllerCenterRight.dispose();
    _controllerCenterLeft.dispose();
    _controllerTopCenter.dispose();
    _controllerBottomCenter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ScaleTransition(
        scale: _scaleAnimation, // Apply zoom-in effect
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomContainer(
                    borderColor: Colors.white,
                    width: Utils.width(context) / 2,
                    height: Utils.height(context) / 2.5,
                    color: DynamicColors.buttonColor,
                    buttonSecondaryColor: DynamicColors.buttonColor,
                    buttonPrimaryColor: DynamicColors.buttonColor,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(height: 20),
                        AnimatedBuilder(
                          animation: _rotationController,
                          builder: (context, child) {
                            return Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.identity()
                                ..setEntry(3, 2, 0.001) // Perspective effect
                                ..rotateY(_rotationAnimation
                                    .value), // Continuous rotation
                              child: CachedNetworkImage(
                                imageUrl: widget.img,
                                width: 150,
                                height: 150,
                              ),
                              // SvgPicture.asset(
                              //   'assets/badges/cryptoMaster.svg', // Your SVG path
                              //   width: 150,
                              //   height: 150,
                              // ),
                            );
                          },
                        ),
                        SizedBox(height: 10),
                        Center(
                          child: Text(
                            widget.title,
                            textAlign: TextAlign.center,
                            style: skranjiRegular(
                                fontSize: 13, color: Colors.white),
                          ),
                        ),
                        CustomContainer(
                          onTap: () async {
                            final ByteData bytes =
                                await rootBundle.load("assets/gifs/stars.gif");
                            final Uint8List gifBytes =
                                bytes.buffer.asUint8List();
                            audioPlayer.play(AssetSource("coin_sound.mp3"));

                            showDialog(
                              barrierDismissible: false,
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  backgroundColor: Colors.transparent,
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.memory(
                                        gifBytes, // Use the GIF bytes to reload the image
                                        gaplessPlayback:
                                            true, // Prevents flickering
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );

                            Future.delayed(Duration(seconds: 4), () async {
                              audioPlayer.stop();
                              Get.back();
                              Get.back();
                            });
                            //
                          },
                          buttonPrimaryColor: DynamicColors.buttonColor,
                          buttonSecondaryColor: DynamicColors.buttonColor,
                          isGradient: true,
                          buttonGradientColor1:
                              DynamicColors.buttonPrimaryColor,
                          buttonGradientColor2:
                              DynamicColors.buttonSecondaryColor,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 50, vertical: 5),
                            child: Text(
                              "Claim",
                              style: josefRegular(
                                  color: DynamicColors.buttonColor),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                      ],
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.topCenter,
                child: ConfettiWidget(
                  confettiController: _controllerTopCenter,
                  blastDirection: pi / 2,
                  maxBlastForce: 5, // set a lower max blast force
                  minBlastForce: 2, // set a lower min blast force
                  emissionFrequency: 0.05,
                  numberOfParticles: 50, // a lot of particles at once
                  gravity: 1,
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: ConfettiWidget(
                  confettiController: _controllerCenterLeft,
                  blastDirection: 0, // radial value - RIGHT
                  emissionFrequency: 0.6,
                  // set the minimum potential size for the confetti (width, height)
                  minimumSize: const Size(10, 10),
                  // set the maximum potential size for the confetti (width, height)
                  maximumSize: const Size(50, 50),
                  numberOfParticles: 1,
                  gravity: 0.1,
                ),
              ),
              // Align(
              //   alignment: Alignment.centerRight,
              //   child: ConfettiWidget(
              //     confettiController: _controllerCenter,
              //     blastDirection: pi, // radial value - LEFT
              //     particleDrag: 0.05, // apply drag to the confetti
              //     emissionFrequency: 0.05, // how often it should emit
              //     numberOfParticles: 20, // number of particles to emit
              //     gravity: 0.05, // gravity - or fall speed
              //     shouldLoop: false,
              //     colors: const [
              //       Colors.green,
              //       Colors.blue,
              //       Colors.pink
              //     ], // manually specify the colors to be used
              //     strokeWidth: 1,
              //     strokeColor: Colors.white,
              //   ),
              // ),
              Align(
                alignment: Alignment.center,
                child: ConfettiWidget(
                  confettiController: _controllerCenter,
                  blastDirection: pi, // radial value - LEFT
                  particleDrag: 0.05, // apply drag to the confetti
                  emissionFrequency: 0.05, // how often it should emit
                  numberOfParticles: 20, // number of particles to emit
                  gravity: 0.05, // gravity - or fall speed
                  shouldLoop: false,
                  blastDirectionality: BlastDirectionality
                      .directional, // don't specify a direction, blast randomly

                  colors: [
                    DynamicColors.buttonPrimaryColor,
                    DynamicColors.buttonSecondaryColor,
                    DynamicColors.primaryColor,
                    DynamicColors.customRedLight,
                    DynamicColors.redLightBottom,
                  ], // manually specify the colors to be used
                  createParticlePath: drawStar, // define a custom shape/path.
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
