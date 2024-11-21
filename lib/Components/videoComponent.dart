import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoAnimationWidget extends StatefulWidget {
  String? video;
  VideoAnimationWidget(this.video);
  @override
  // ignore: library_private_types_in_public_api
  _VideoAnimationWidgetState createState() => _VideoAnimationWidgetState();
}

class _VideoAnimationWidgetState extends State<VideoAnimationWidget> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.video!);

    _controller.addListener(() {
      setState(() {});
    });
    _controller.setLooping(true);
    _controller.initialize().then((_) => setState(() {}));
    _controller.play();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(20),
        child: AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: VideoPlayer(_controller),
        ),
      ),
      // SingleChildScrollView(
      //   child: Column(
      //     children: <Widget>[
      //       Container(
      //         padding: const EdgeInsets.only(top: 20.0),
      //       ),
      //       const Text('With assets mp4'),
      //       Container(
      //         padding: const EdgeInsets.all(20),
      //         child: AspectRatio(
      //           aspectRatio: _controller.value.aspectRatio,
      //           child: Stack(
      //             alignment: Alignment.bottomCenter,
      //             children: <Widget>[
      //               VideoPlayer(_controller),
      //               // VideoProgressIndicator(_controller, allowScrubbing: true),
      //             ],
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
