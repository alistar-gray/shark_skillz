// // library game_levels_scrolling_map;
// //
// // import 'dart:async';
// // import 'dart:ui' as ui show Image;
// //
// // import 'package:flutter/material.dart';
// // import 'package:xml/xml.dart';
// //
// // import '../helper/utils.dart';
// // import 'config/q.dart';
// // import 'model/point_model.dart';
// // import 'widgets/loading_progress.dart';
// //
// // class GameLevelsScrollingMap extends StatefulWidget {
// //   double? height;
// //   double? width;
// //
// //   double? imageHeight;
// //   double? imageWidth;
// //
// //   double? currentPointDeltaY;
// //   String imageUrl;
// //   String? svgUrl = "";
// //
// //   List<double>? x_values = [];
// //   List<double>? y_values = [];
// //
// //   List<PointModel>? points = [];
// //
// //   double? pointsPositionDeltaX = 0;
// //   double? pointsPositionDeltaY = 0;
// //
// //   bool isScrollable = false;
// //   Axis? direction = Axis.horizontal;
// //   bool? reverseScrolling = false;
// //
// //   Widget? backgroundImageWidget;
// //
// //   GameLevelsScrollingMap({
// //     this.imageUrl = "",
// //     @required this.width,
// //     this.imageWidth,
// //     this.imageHeight,
// //     this.svgUrl,
// //     this.points,
// //     this.x_values,
// //     this.y_values,
// //     this.pointsPositionDeltaX,
// //     this.pointsPositionDeltaY,
// //     this.currentPointDeltaY,
// //     this.backgroundImageWidget,
// //     Key? key,
// //   }) : super(key: key);
// //
// //   GameLevelsScrollingMap.scrollable( {this.imageUrl = "",
// //     this.width,
// //     this.height,
// //     this.imageWidth,
// //     this.imageHeight,
// //     this.direction,
// //     this.currentPointDeltaY,
// //     this.svgUrl,
// //     this.points,
// //     this.x_values,
// //     this.y_values,
// //     this.pointsPositionDeltaX,
// //     this.pointsPositionDeltaY,
// //     this.reverseScrolling,
// //     this.backgroundImageWidget,
// //     Key? key,
// //   }) : super(key: key) {
// //     isScrollable = true;
// //   }
// //
// //   @override
// //   _GameLevelsScrollingMapState createState() => _GameLevelsScrollingMapState();
// // }
// //
// // class _GameLevelsScrollingMapState extends State<GameLevelsScrollingMap> {
// //   List<double>? newX_values = [];
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //
// //     WidgetsBinding.instance!.addPostFrameCallback((_) async {
// //       initDeviceDimensions();
// //       initDefaults();
// //
// //       if (widget.svgUrl!.isNotEmpty) {
// //         await _getPathFromSVG();
// //       }
// //       await _loadImage(path : widget.imageUrl);
// //       if (widget.isScrollable) {
// //         int currentIndex =
// //         widget.points!.indexWhere((point) => point.isCurrent!);
// //         if (currentIndex != -1 && newX_values!.isNotEmpty) {
// //           _scrollController.animateTo(newX_values![currentIndex],
// //               duration: const Duration(milliseconds: 1000),
// //               curve: Curves.easeIn);
// //         }
// //       }
// //     });
// //   }
// //
// //   void initDeviceDimensions() {
// //     Q.deviceWidth = MediaQuery
// //         .of(context)
// //         .size
// //         .width;
// //     Q.deviceHeight = MediaQuery
// //         .of(context)
// //         .size
// //         .height;
// //
// //     print("${Q.TAG} Device Dimensions : ${Q.deviceWidth} x ${Q.deviceHeight}");
// //   }
// //
// //   void initDefaults() {
// //     widget.svgUrl ??= "";
// //     widget.x_values ??= [];
// //     widget.y_values ??= [];
// //     widget.points ??= [];
// //     widget.pointsPositionDeltaX ??= 0;
// //     widget.pointsPositionDeltaY ??= 0;
// //     widget.direction ??= Axis.horizontal;
// //     widget.reverseScrolling ??= false;
// //     widget.height ??= Q.deviceHeight;
// //     if (widget.direction == Axis.vertical) {
// //       widget.width ??= Q.deviceWidth;
// //     } else if (widget.direction == Axis.horizontal) {
// //       widget.width ??= 0;
// //     }
// //     if (widget.width == double.infinity) {
// //       widget.width = Q.deviceWidth;
// //     }
// //
// //     print("widget.height : ${widget.height}");
// //   }
// //
// //   final _scrollController = ScrollController();
// //   final _key = GlobalKey();
// //   List<Widget> widgets = [];
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //         alignment: Alignment.center,
// //         key: widget.key ?? _key,
// //         color: Colors.red,
// //         width: widget.width != 0 ? widget.width : maxWidth,
// //         height: maxHeight,
// //         child: widget.isScrollable
// //             ? SingleChildScrollView(
// //           controller: _scrollController,
// //           scrollDirection: widget.direction ?? Axis.horizontal,
// //           reverse: widget.reverseScrolling ?? false,
// //           child: aspectRatioWidget(),
// //         )
// //             : aspectRatioWidget());
// //   }
// //
// //   Widget aspectRatioWidget() {
// //     return AspectRatio(
// //       aspectRatio: aspectRatio,
// //       child: LayoutBuilder(
// //         builder: (BuildContext context, BoxConstraints constraints) {
// //           return imageWidth != 0
// //               ? Stack(
// //               textDirection: TextDirection.ltr,
// //               alignment: AlignmentDirectional.topStart,
// //               children: widgets)
// //               : const LoadingProgress();
// //         },
// //       ),
// //     );
// //   }
// //
// //   bool isImageLoaded = false;
// //
// //   double aspectRatio = 1;
// //   double imageWidth = 0;
// //   double imageHeight = 0;
// //   double maxWidth = 0;
// //   double maxHeight = 0;
// //
// //   Completer<ui.Image> completer = Completer<ui.Image>();
// //   ImageStream? stream;
// //   ImageStreamListener? listener;
// //   Future<ui.Image> _loadImage({String path = ""}) async {
// //
// //     if(path.isEmpty){
// //       imageStreamListenerCallBack();
// //     }else {
// //       if (path.contains("assets")) {
// //         stream = AssetImage(path).resolve(ImageConfiguration.empty);
// //       } else {
// //         stream = NetworkImage(path).resolve(ImageConfiguration.empty);
// //       }
// //
// //       listener = ImageStreamListener((ImageInfo frame, bool synchronousCall) {
// //         imageStreamListenerCallBack(frame:frame,synchronousCall:synchronousCall);
// //       });
// //
// //       stream?.addListener(listener!);
// //     }
// //     return completer.future;
// //   }
// //
// //   ui.Image? image;
// //   void imageStreamListenerCallBack({ImageInfo? frame, bool? synchronousCall}){
// //     if(frame != null) {
// //       image = frame?.image;
// //     }
// //     imageWidth = widget.imageWidth ?? image!.width.toDouble();
// //     imageHeight = widget.imageHeight ?? image!.height.toDouble();
// //
// //     print("${Q.TAG} image path : ${widget.imageUrl}");
// //     print("${Q.TAG} image dimensions : $imageWidth x $imageHeight");
// //
// //     aspectRatio = imageWidth / imageHeight;
// //
// //     if (widget.isScrollable) {
// //       if (widget.direction == Axis.horizontal) {
// //         maxHeight = widget.height!;
// //         maxWidth = maxHeight * aspectRatio;
// //       } else if (widget.direction == Axis.vertical) {
// //         maxWidth = widget.width!;
// //         maxHeight = maxWidth / aspectRatio;
// //       }
// //     } else {
// //       maxWidth = widget.width!;
// //       maxHeight = maxWidth / aspectRatio;
// //     }
// //
// //     print(
// //         "${Q
// //             .TAG} image all dimensions : $imageWidth : $imageHeight : $aspectRatio");
// //     print(
// //         "${Q
// //             .TAG} image new dimensions : $maxWidth : $maxHeight : $aspectRatio");
// //
// //     widgets.add(backgroundImage());
// //     drawPoints();
// //
// //     if(image!= null) {
// //       completer.complete(image);
// //       stream?.removeListener(listener!);
// //     }
// //
// //     setState(() => {});
// //   }
// //
// //   Widget backgroundImage() {
// //     return Container(
// //       height: maxHeight,
// //       width: maxWidth,
// //       child: imageWidth != 0
// //           ? widget.backgroundImageWidget ?? (widget.imageUrl.contains("assets")
// //           ? Image.asset(widget.imageUrl, fit: BoxFit.fill,filterQuality: FilterQuality.high)
// //           : Image.network(widget.imageUrl, fit: BoxFit.fill,filterQuality: FilterQuality.high))
// //           : const LoadingProgress(),
// //     );
// //   }
// //
// //   void drawPoints() {
// //     double halfScreenSize = (MediaQuery
// //         .of(context)
// //         .size
// //         .width) / 2;
// //     print("${Q.TAG} maxWidth / imageWidth : ${maxWidth / imageWidth}");
// //     print("${Q.TAG} maxHeight / imageHeight : ${maxHeight / imageHeight}");
// //
// //     for (int i = 0; i < widget.points!.length; i++) {
// //       //widget.points!.add(PointModel(100, testWidget(i)));
// //       if (widget.x_values!.length > i) {
// //         var x = (widget.x_values![i] * maxWidth / imageWidth) +
// //             widget.pointsPositionDeltaX!;
// //
// //         x = x - (widget.points![i].width! / 2);
// //         newX_values!.add((x - halfScreenSize).abs());
// //
// //         var y = ((widget.y_values![i] * maxHeight / imageHeight) +
// //             widget.pointsPositionDeltaY!);
// //         if (widget.points![i].isCurrent! && widget.currentPointDeltaY != null) {
// //           y = y - widget.currentPointDeltaY!;
// //         }
// //         y = y - (widget.points![i].width! / 2);
// //
// //         print(
// //             "${Q.TAG} old x,y : ${widget.x_values![i]},${widget
// //                 .y_values![i]} ## new x,y : $x,$y");
// //         widgets.add(pointWidget(x, y, child: widget.points![i].child));
// //       } else {
// //         break;
// //       }
// //     }
// //   }
// //
// //   Widget pointWidget(double x, double y, {Widget? child}) {
// //     return Positioned(child: child ?? Container(), left: x, top: y);
// //   }
// //
// //   String? _pathSVG;
// //
// //   Future _getPathFromSVG() async {
// //     await getPointsPathFromXML().then((value) {
// //       _pathSVG = value.replaceAll(",", " ");
// //       print("pathSVG : $_pathSVG");
// //       List<String> arrayOfPoints = _pathSVG!.split(" ");
// //       for (int i = 0; i < arrayOfPoints.length; i++) {
// //         if (i % 2 == 0) {
// //           widget.x_values!.add(double.parse(arrayOfPoints[i]));
// //         } else {
// //           widget.y_values!.add(double.parse(arrayOfPoints[i]));
// //         }
// //       }
// //     });
// //   }
// //
// //   Future<String> getPointsPathFromXML() async {
// //     String path = "";
// //     XmlDocument x = await Utils.readSvg(widget.svgUrl!);
// //     Utils.getXmlWithClass(x, "st0").forEach((element) {
// //       path = element.getAttribute("points")!;
// //     });
// //     return path;
// //   }
// // }

// import 'dart:async';

// import 'package:audioplayers/audioplayers.dart';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MaterialApp(home: _SimpleExampleApp()));
// }

// class _SimpleExampleApp extends StatefulWidget {
//   const _SimpleExampleApp();

//   @override
//   _SimpleExampleAppState createState() => _SimpleExampleAppState();
// }

// class _SimpleExampleAppState extends State<_SimpleExampleApp> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Simple Player'),
//       ),
//       body: PlayerWidget(),
//     );
//   }
// }

// // The PlayerWidget is a copy of "/lib/components/player_widget.dart".
// //#region PlayerWidget

// class PlayerWidget extends StatefulWidget {
//   const PlayerWidget({
//     super.key,
//   });

//   @override
//   State<StatefulWidget> createState() {
//     return _PlayerWidgetState();
//   }
// }

// class _PlayerWidgetState extends State<PlayerWidget> {
//   late AudioPlayer player = AudioPlayer();
//   PlayerState? _playerState;
//   Duration? _duration;
//   Duration? _position;

//   StreamSubscription? _durationSubscription;
//   StreamSubscription? _positionSubscription;
//   StreamSubscription? _playerCompleteSubscription;
//   StreamSubscription? _playerStateChangeSubscription;

//   bool get _isPlaying => _playerState == PlayerState.playing;

//   bool get _isPaused => _playerState == PlayerState.paused;

//   String get _durationText => _duration?.toString().split('.').first ?? '';

//   String get _positionText => _position?.toString().split('.').first ?? '';

//   @override
//   void initState() {
//     super.initState();
//     // Use initial values from player
//     _playerState = player.state;
//     player.getDuration().then(
//           (value) => setState(() {
//             _duration = value;
//           }),
//         );
//     player.getCurrentPosition().then(
//           (value) => setState(() {
//             _position = value;
//           }),
//         );
//     _initStreams();
//   }

//   @override
//   void setState(VoidCallback fn) {
//     // Subscriptions only can be closed asynchronously,
//     // therefore events can occur after widget has been disposed.
//     if (mounted) {
//       super.setState(fn);
//     }
//   }

//   @override
//   void dispose() {
//     _durationSubscription?.cancel();
//     _positionSubscription?.cancel();
//     _playerCompleteSubscription?.cancel();
//     _playerStateChangeSubscription?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final color = Theme.of(context).primaryColor;
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: <Widget>[
//         Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             IconButton(
//               key: const Key('play_button'),
//               onPressed: _isPlaying ? null : _play,
//               iconSize: 48.0,
//               icon: const Icon(Icons.play_arrow),
//               color: color,
//             ),
//             IconButton(
//               key: const Key('pause_button'),
//               onPressed: _isPlaying ? _pause : null,
//               iconSize: 48.0,
//               icon: const Icon(Icons.pause),
//               color: color,
//             ),
//             IconButton(
//               key: const Key('stop_button'),
//               onPressed: _isPlaying || _isPaused ? _stop : null,
//               iconSize: 48.0,
//               icon: const Icon(Icons.stop),
//               color: color,
//             ),
//           ],
//         ),
//         Slider(
//           onChanged: (value) {
//             final duration = _duration;
//             if (duration == null) {
//               return;
//             }
//             final position = value * duration.inMilliseconds;
//             player.seek(Duration(milliseconds: position.round()));
//           },
//           value: (_position != null &&
//                   _duration != null &&
//                   _position!.inMilliseconds > 0 &&
//                   _position!.inMilliseconds < _duration!.inMilliseconds)
//               ? _position!.inMilliseconds / _duration!.inMilliseconds
//               : 0.0,
//         ),
//         Text(
//           _position != null
//               ? '$_positionText / $_durationText'
//               : _duration != null
//                   ? _durationText
//                   : '',
//           style: const TextStyle(fontSize: 16.0),
//         ),
//       ],
//     );
//   }

//   void _initStreams() {
//     _durationSubscription = player.onDurationChanged.listen((duration) {
//       setState(() => _duration = duration);
//     });

//     _positionSubscription = player.onPositionChanged.listen(
//       (p) => setState(() => _position = p),
//     );

//     _playerCompleteSubscription = player.onPlayerComplete.listen((event) {
//       setState(() {
//         _playerState = PlayerState.stopped;
//         _position = Duration.zero;
//       });
//     });

//     _playerStateChangeSubscription =
//         player.onPlayerStateChanged.listen((state) {
//       setState(() {
//         _playerState = state;
//       });
//     });
//   }

//   Future<void> _play() async {
//     await player.play(UrlSource(
//         "https://sharkskillz-backend.gologonow.app/storage/audio/questions/zhn6kycksArGFK5EW6NBRBb6hJQV6yyL8oDirO9j.mp3"));
//     await player.resume();
//     setState(() => _playerState = PlayerState.playing);
//   }

//   Future<void> _pause() async {
//     await player.pause();
//     setState(() => _playerState = PlayerState.paused);
//   }

//   Future<void> _stop() async {
//     await player.stop();
//     setState(() {
//       _playerState = PlayerState.stopped;
//       _position = Duration.zero;
//     });
//   }
// }

// //#endregion

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class PaginatedTransactionHistory extends StatefulWidget {
//   @override
//   _PaginatedTransactionHistoryState createState() => _PaginatedTransactionHistoryState();
// }

// class _PaginatedTransactionHistoryState extends State<PaginatedTransactionHistory> {
//   static const int pageSize = 12; // Number of items per page
//   int currentPage = 1; // Track current page, starting from 1
//   bool isLoading = false; // Track loading state
//   bool hasMoreData = true; // Track if more data is available
//   List<TransactionHistoryData> transactions = []; // Store fetched data
//   final ScrollController _scrollController = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     _fetchPage(currentPage); // Fetch initial page

//     // Listen to scroll events
//     _scrollController.addListener(() {
//       if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
//         _fetchPage(currentPage); // Fetch next page when reaching the end
//       }
//     });
//   }

//   Future<void> _fetchPage(int pageKey) async {
//     if (isLoading || !hasMoreData) return;

//     setState(() {
//       isLoading = true;
//     });

//     try {
//       // Fetch transaction history from your service
//       final transactionHistoryModel = await dashboardData.getTransactionHistory(pageKey);

//       // Check if this is the last page
//       final isLastPage = transactionHistoryModel.data!.data!.length < pageSize;

//       setState(() {
//         transactions.addAll(transactionHistoryModel.data!.data!); // Append new data to list
//         hasMoreData = !isLastPage; // Set if more data is available
//         currentPage++; // Increment page for next fetch
//       });
//     } catch (error) {
//       // Handle error
//       print("Error fetching data: $error");
//     } finally {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose(); // Dispose the controller to avoid memory leaks
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Transaction History")),
//       body: ListView.builder(
//         controller: _scrollController, // Attach the ScrollController
//         itemCount: transactions.length + (hasMoreData ? 1 : 0), // Show loader if more data
//         itemBuilder: (context, index) {
//           if (index < transactions.length) {
//             // Display transaction data
//             final data = transactions[index];
//             return TransactionHistoryItemWidget(data);
//           } else {
//             // Show loading indicator at the end
//             return Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: CircularProgressIndicator(),
//               ),
//             );
//           }
//         },
//       ),
//     );
//   }
// }

//  // Todo Get Notificaion
//   RxInt page = 1.obs;
//   RxBool isNotificationLoading = false.obs;
//   bool notificationWait = false;
//   changePage(int pageNumber) {
//     page.value = pageNumber;
//   }

//   NotificationModel? notificationModel;
//   Future<dynamic> getAllNotification(
//       {fullUrl, String url = 'notifications'}) async {
//     isNotificationLoading.value = true; // Start loading
//     final response = await API().getApi(url: "notifications", fullUrl: fullUrl);
//     if (response.statusCode == 200) {
//       if (fullUrl == null) {
//         notificationModel = NotificationModel.fromJson(response.data);
//       } else {
//         notificationModel!.data!.datas!
//             .addAll(NotificationModel.fromJson(response.data).data!.datas!);
//         notificationModel!.data!.nextPageUrl =
//             NotificationModel.fromJson(response.data).data!.nextPageUrl;
//         notificationWait = false;
//       }
//     }
//     isNotificationLoading.value = false; // Stop loading
//     update();
//   }
// }

// body: NotificationListener<ScrollNotification>(
//           onNotification: (ScrollNotification scrollInfo) {
//             if (scrollInfo.metrics.pixels ==
//                 scrollInfo.metrics.maxScrollExtent) {
//               if (controller.notificationModel!.data!.nextPageUrl != null) {
//                 if (controller.notificationWait == false) {
//                   controller.notificationWait = true;
//                   Future.delayed(Duration(seconds: 2), () {
//                     controller.notificationWait = false;
//                   });
//                   controller.getAllNotification(
//                       fullUrl: controller.notificationModel!.data!.nextPageUrl);
//                   return true;
//                 }
//               }
//               return false;
//             }
//             return false;
//           },
//           child: GetBuilder<AuthController>(initState: (state) {
//             controller.getAllNotification();
//           },))

// import 'package:flutter/material.dart';

// class PaginatedListView extends StatefulWidget {
//   @override
//   _PaginatedListViewState createState() => _PaginatedListViewState();
// }

// class _PaginatedListViewState extends State<PaginatedListView> {
  
//   int _currentPage = 1;
//   bool _isLoading = false;
//   bool _hasMoreItems = true;

//   @override
//   void initState() {
//     super.initState();
//     _fetchItems();
//   }

//   Future<void> _fetchItems() async {
//     if (_isLoading || !_hasMoreItems) return;

//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       List<Item> fetchedItems = await _apiService.fetchItems(_currentPage);
//       setState(() {
//         _currentPage++;
//         _isLoading = false;
//         if (fetchedItems.isEmpty) {
//           _hasMoreItems = false;
//         }
//         _items.addAll(fetchedItems);
//       });
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//         // Handle error
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Paginated List')),
//       body: NotificationListener<ScrollNotification>(
//         onNotification: (scrollInfo) {
//           if (! _isLoading && _hasMoreItems && scrollInfo.metrics.pixels == scrollInfo.metrics.maxScrollExtent) {
//             _fetchItems();
//           }
//           return false;
//         },
//         child: ListView.builder(
//           itemCount: _items.length + (_hasMoreItems ? 1 : 0),
//           itemBuilder: (context, index) {
//             if (index == _items.length) {
//               return Center(child: CircularProgressIndicator());
//             }
//             return ListTile(
//               title: Text(_items[index].title),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
 