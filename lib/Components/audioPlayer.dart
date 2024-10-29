import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Network/Url.dart';

class AudioPlayerService extends GetxService {
  AudioPlayer? player;
  var playerState = PlayerState.stopped.obs;
  var duration = Duration.zero.obs;
  var position = Duration.zero.obs;

  @override
  void onInit() {
    super.onInit();
    player = AudioPlayer();
    player!.setReleaseMode(ReleaseMode.stop);
    _initStreams();
  }

  void _initStreams() {
    player!.onDurationChanged.listen((newDuration) {
      duration.value = newDuration;
    });

    player!.onPositionChanged.listen((newPosition) {
      position.value = newPosition;
    });

    player!.onPlayerComplete.listen((_) {
      playerState.value = PlayerState.stopped;
      position.value = Duration.zero;
    });

    player!.onPlayerStateChanged.listen((newState) {
      playerState.value = newState;
    });
  }

  Future<void> play(String url) async {
    loadAudio(url);
    await player!.resume();
    playerState.value = PlayerState.playing;
  }

  Future<void> pause() async {
    await player!.pause();
    playerState.value = PlayerState.paused;
  }

  Future<void> togglePlayPause(String url) async {
    if (playerState.value == PlayerState.playing) {
      await pause();
    } else {
      await play(url);
    }
  }

  Future<void> loadAudio(String url) async {
    final String audioUrl = Environment().config.audioUrl;

    String finalUrl = audioUrl + url;
    await player!.setSource(UrlSource(finalUrl));
  }
  // void _initStreams() {
  //   player!.onDurationChanged.listen((newDuration) {
  //     duration.value = newDuration;
  //   });

  //   player!.onPositionChanged.listen((newPosition) {
  //     position.value = newPosition;
  //   });

  //   player!.onPlayerComplete.listen((_) {
  //     playerState.value = PlayerState.stopped;
  //     position.value = Duration.zero;
  //   });

  //   player!.onPlayerStateChanged.listen((newState) {
  //     playerState.value = newState;
  //   });
  // }

  // Future<void> play() async {
  //   await player!.resume();
  //   playerState.value = PlayerState.playing;
  // }

  // Future<void> pause() async {
  //   await player!.pause();
  //   playerState.value = PlayerState.paused;
  // }

  Future<void> stop() async {
    await player!.stop();
    playerState.value = PlayerState.stopped;
    position.value = Duration.zero;
  }

  // Future<void> togglePlayPause() async {
  //   if (playerState.value == PlayerState.playing) {
  //     await pause();
  //   } else {
  //     await play();
  //   }
  // }
}
