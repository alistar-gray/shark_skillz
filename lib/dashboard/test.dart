import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;
import 'package:flutter_svg/svg.dart';

class CoinAnimationScreen extends StatefulWidget {
  @override
  _CoinAnimationScreenState createState() => _CoinAnimationScreenState();
}

class _CoinAnimationScreenState extends State<CoinAnimationScreen> {
  int coinCount = 0; // The current coin count
  List<Widget> animatedCoins = []; // List to store coins being animated
  int remainingCoins = 0; // Coins left to animate

  final GlobalKey buttonKey = GlobalKey(); // Key to track the button's position

  // Trigger the reward animation
  void claimReward(int rewardCoins) {
    RenderBox? buttonBox =
        buttonKey.currentContext?.findRenderObject() as RenderBox?;
    if (buttonBox == null) return;

    // Get the position of the button
    Offset buttonPosition = buttonBox.localToGlobal(Offset.zero);
    double startX = buttonPosition.dx;
    double startY = buttonPosition.dy;

    setState(() {
      remainingCoins = rewardCoins;
    });

    // Animate each coin with a delay
    for (int i = 0; i < rewardCoins; i++) {
      Future.delayed(Duration(milliseconds: i * 100), () {
        setState(() {
          animatedCoins.add(CoinWidget(
            key: UniqueKey(),
            onAnimationComplete: () {
              setState(() {
                coinCount++; // Increment the coin counter
                remainingCoins--; // Reduce remaining coins count
                animatedCoins.removeAt(0); // Remove the animated coin
              });
            },
            startOffset: Offset(
              startX / MediaQuery.of(context).size.width * 0.1, // Normalize x
              startY / MediaQuery.of(context).size.height * 0.01, // Normalize y
            ),
            randomOffset: Offset(
              Random().nextDouble() * 0.2 - 0.1, // Small random spread
              Random().nextDouble() * 0.1, // Vertical randomness
            ),
          ));
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Coin Animation Example"),
      ),
      body: Stack(
        children: [
          // Main UI
          Center(
            child: ElevatedButton(
              key: buttonKey, // Assign the key to track position
              onPressed: () => claimReward(10), // Claim 10 coins
              child: Text("Claim Reward"),
            ),
          ),
          // Coin Counter
          Positioned(
            top: 50,
            right: 20,
            child: Row(
              children: [
                svg.SvgPicture.asset("assets/badge.svg"),
                SizedBox(width: 8),
                Text(
                  "$coinCount",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          // Coin Animations
          ...animatedCoins,
        ],
      ),
    );
  }
}

class CoinWidget extends StatefulWidget {
  final VoidCallback onAnimationComplete;
  final Offset startOffset;
  final Offset randomOffset;

  const CoinWidget({
    Key? key,
    required this.onAnimationComplete,
    required this.startOffset,
    required this.randomOffset,
  }) : super(key: key);

  @override
  _CoinWidgetState createState() => _CoinWidgetState();
}

class _CoinWidgetState extends State<CoinWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _positionAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    // Define the animation (from the button's position to the top-right corner)
    _positionAnimation = Tween<Offset>(
      begin: Offset(
        widget.startOffset.dx +
            widget.randomOffset.dx, // Starting x with spread
        widget.startOffset.dy +
            widget.randomOffset.dy, // Starting y with spread
      ),
      end: Offset(0.3, -0.4), // End at the coin counter
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // Start the animation
    _controller.forward().then((_) {
      widget.onAnimationComplete(); // Notify when the animation completes
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Positioned.fill(
            child: FractionalTranslation(
              translation: _positionAnimation.value,
              child: child,
            ),
          );
        },
        child: Image.asset(
          "assets/badge1.png",
          height: 32,
          width: 32,
          // fit: BoxFit.fill,
        ));
  }
}
