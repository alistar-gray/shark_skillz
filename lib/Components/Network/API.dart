import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:sharkSkills/Components/Network/interceptor.dart';
import 'package:sharkSkills/Components/loader.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart' as getx;
import 'package:get_storage/get_storage.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'Url.dart';

const String profileOne = "https://firebasestorage.googleapis.com/v0/b/sharkskills-d4736.appspot.com/o/1stProfile.jpeg?alt=media&token=83e88a97-4a4c-4bcc-8ed3-f35a9300fcd3";
const String profileTwo = "https://firebasestorage.googleapis.com/v0/b/sharkskills-d4736.appspot.com/o/2ndProfile.jpeg?alt=media&token=f5d81ed7-37f6-41cc-9c25-19e3cc0d2624";
const String profileThree = "https://firebasestorage.googleapis.com/v0/b/sharkskills-d4736.appspot.com/o/3rdProfile.jpeg?alt=media&token=b4b2fe68-913d-45e5-8d51-eec1caae5e0b";

final String baseUrl = Environment().config.baseUrl;
final String apiUrl = Environment().config.apiUrl;
final String imageUrl = Environment().config.imageUrl;
final String socketUrl = Environment().config.socketUrl;

const String mapKey = "AIzaSyC_-hLFYGAJC_IBMnFBKZLq2IS1qr7tJgQ";
const String groupPlaceholder =
    "https://www.kindpng.com/picc/m/419-4196045_group-head-avatar-icon-group-png-transparent-png.png";

class Api {
  static final Api singleton = Api._internal();
  factory Api() {
    return singleton;
  }

  Api._internal();

  final sp = GetStorage();

  Future<dynamic> interceptorGet(String url,
      {fullUrl, queryParameters, firstTime = false}) async {
    Dio dio = Dio(BaseOptions(
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ));
    dio.interceptors.add(
      RetryOnConnectionChangeInterceptor(
          requestRetry: DioConnectivityRequestRetry(
            dio: dio,
            connectivity: Connectivity(),
          ),
          firstTime: firstTime),
    );
    dio.options.headers['Authorization'] = "Bearer ${sp.read('token')}";
    // if(fullUrl != null){
    //   if (fullUrl.contains("http://18.223.229.217/api/")) {
    //     fullUrl = fullUrl.replaceFirst("http://18.223.229.217/api/",
    //         "http://18.223.229.217/hero-self/api/");
    //   }
    // }
    if (url != "") {
      try {
        final response = await dio.get(fullUrl ?? apiUrl + url,
            queryParameters: queryParameters);
        return response;
      } on SocketException {
        BotToast.showText(text: 'No Internet connection');
      } on DioException catch (e) {
        return returnResponse(e.response!);
      }
    }
  }

  Future<dynamic> get(String url, {fullUrl, queryParameters}) async {
    Dio dio = Dio(BaseOptions(
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ));
    // if(fullUrl != null){
    //   if (fullUrl.contains("http://18.223.229.217/api/")) {
    //     fullUrl = fullUrl.replaceFirst("http://18.223.229.217/api/",
    //         "http://18.223.229.217/hero-self/api/");
    //   }
    // }
    print('Api Get, url $url');
    dio.options.headers['Authorization'] = "Bearer ${sp.read('token')}";

      try {
        final response = await dio.get(fullUrl ?? apiUrl + url,
            queryParameters: queryParameters,options: Options(
          headers: {
          Headers.acceptHeader: "application/json",
          },
        ),);
        return response;
      } on SocketException {
        BotToast.showText(text: 'No Internet connection');
      } on DioException catch (e) {
        return returnResponse(e.response!);
      }

  }

  Future<dynamic> delete(formData, String url, {isProgressShow = false}) async {
    if (isProgressShow == false) {
      BotToast.showLoading();
    }
    Dio dio = Dio(BaseOptions(
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ));
    dio.options.headers['Authorization'] = "Bearer ${sp.read('token')}";

    try {
      final response = await dio.post(
        apiUrl + url,
        data: formData,
        options: Options(
          headers: {
            Headers.acceptHeader: "application/json",
          },
        ),
      );
      Future.delayed(Duration(seconds: 1), () {
        if (isProgressShow == false) {
          BotToast.closeAllLoading();
        }
      });
      return response;
    } on SocketException {
      Future.delayed(Duration(seconds: 1), () {
        if (isProgressShow == false) {
          BotToast.closeAllLoading();
        }
      });
      BotToast.showText(text: 'No Internet connection');
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout) {
        BotToast.closeAllLoading();
        BotToast.showText(text: "Connection Timeout Exception");
        throw Exception("Connection Timeout Exception");
      }
      Future.delayed(Duration(seconds: 1), () {
        if (isProgressShow == false) {
          BotToast.closeAllLoading();
        }
      });
      return returnResponse(e.response!);
    }
  }

  Future<dynamic> post(formData, url,
      {auth = false,
      multiPart = false,
      nonFormContent = false,
      isProgressShow = false,
      bool video = false,
      bool firstTime = false,
      int? rand,
      fullUrl}) async {
    if (isProgressShow == false) {
      showLoading();
    }
    // if(fullUrl != null){
    //   if (fullUrl.contains("http://18.223.229.217/api/")) {
    //     fullUrl = fullUrl.replaceFirst("http://18.223.229.217/api/",
    //         "http://18.223.229.217/hero-self/api/");
    //   }
    // }
    Dio dio = Dio();
    if (auth == false) {
      print(sp.read('token'));
      dio.options.headers['Authorization'] = "Bearer ${sp.read('token')}";
    }

    try {
      dynamic response = await dio.post(
        fullUrl ?? apiUrl + url,
        data: formData,
        options: multiPart == true
            ? Options(
                headers: {
                  Headers.acceptHeader: "application/json",
                },
                contentType: 'multipart/form-data',
              )
            : Options(
                headers: {
                    Headers.acceptHeader: "application/json",
                  },
                contentType: nonFormContent == false
                    ? null
                    : "application/x-www-form-urlencoded"),
        onSendProgress: video == true
            ? (int sent, int total) {
                onProgress(video, rand, total, sent, fullUrl, fromChat: true);
              }
            : null,
      );

        BotToast.closeAllLoading();

      return response;
    } on DioException catch (e) {
      BotToast.closeAllLoading();
      // if (isProgressShow == false) {
      //   BotToast.closeAllLoading();
      // }

      if (e.type == DioExceptionType.connectionError) {
        BotToast.showText(text: 'No Internet connection');
      }
      return returnResponse(e.response,firstTime:firstTime);
    } on SocketException catch (e) {
      BotToast.closeAllLoading();
      print("error $e");
    }
  }

  final notifications = FlutterLocalNotificationsPlugin();
  getx.RxDouble progress = 0.0.obs;
  CancelToken cancelToken = CancelToken();
  Future<dynamic> messagePost(formData, url,
      {auth = false,
      multiPart = false,
      nonFormContent = false,
      isProgressShow = false,
      video = false,
      fromChat = false,
      int? rand,
      String? inboxId,
      fullUrl}) async {
    if (isProgressShow == false) {
      showLoading();
    }
    // if(fullUrl != null){
    //   if (fullUrl.contains("http://18.223.229.217/api/")) {
    //     fullUrl = fullUrl.replaceFirst("http://18.223.229.217/api/",
    //         "http://18.223.229.217/hero-self/api/");
    //   }
    // }
    if (cancelToken.isCancelled) {
      cancelToken = CancelToken();
    }
    Dio dio = Dio();

    dio.options.headers['Authorization'] = "Bearer ${sp.read('token')}";

    try {
      dynamic response = await dio.post(
        fullUrl ?? apiUrl + url,
        data: formData,
        cancelToken: cancelToken,
        onSendProgress: video == true
            ? (int sent, int total) {
                onProgress(video, rand, total, sent, fullUrl,
                    inboxId: inboxId, fromChat: true);
              }
            : null,
        options: multiPart == true
            ? Options(
                headers: {
                  Headers.acceptHeader: "application/json",
                },
                contentType: 'multipart/form-data',
              )
            : Options(
                headers: {
                    Headers.acceptHeader: "application/json",
                  },
                contentType: nonFormContent == false
                    ? null
                    : "application/x-www-form-urlencoded"),
      );
      if (isProgressShow == false) {
        BotToast.closeAllLoading();
      }
      return response;
    } on DioException catch (e) {
      if (isProgressShow == false) {
        BotToast.closeAllLoading();
      }

      if (e.type == DioExceptionType.connectionError) {
        BotToast.showText(text: 'No Internet connection');
      }
      return returnResponse(e.response);
    } on SocketException catch (e) {
      print("error $e");
    }
  }
  Future<dynamic> videoPost(formData, url,
      {int? rand,
        fullUrl}) async {
      // showLoading();

    // if(fullUrl != null){
    //   if (fullUrl.contains("http://18.223.229.217/api/")) {
    //     fullUrl = fullUrl.replaceFirst("http://18.223.229.217/api/",
    //         "http://18.223.229.217/hero-self/api/");
    //   }
    // }
    Dio dio = Dio();
      dio.options.headers['Authorization'] = "Bearer ${sp.read('token')}";


    try {
      dynamic response = await dio.post(
        fullUrl ?? apiUrl + url,
        data: formData,
        options:  Options(
          headers: {
            Headers.acceptHeader: "application/json",
          },
          contentType: 'multipart/form-data',
        ),
        onSendProgress: (int sent, int total) {
          onProgress(true, rand, total, sent, fullUrl);
        }
      );

      // BotToast.closeAllLoading();

      return response;
    } on DioException catch (e) {
        // BotToast.closeAllLoading();


      if (e.type == DioExceptionType.connectionError) {
        BotToast.showText(text: 'No Internet connection');
      }
      return returnResponse(e.response);
    } on SocketException catch (e) {
      print("error $e");
    }
  }
  onProgress(video, rand, total, sent, fullUrl, {inboxId, fromChat = false, fromVideo = false}) {
    progress.value = (sent / total);

    // if (progress.value == 1.0) {
    //   if (fromChat == true) {
    //     if (inboxId != null) {
    //       ChatController controller = getx.Get.find();
    //       controller.getUserChat(inboxId, fullUrl: fullUrl);
    //     }
    //   }else if(fromVideo == true){
    //     NewsFeedController controller = getx.Get.find();
    //     controller.getAllVideos();
    //     controller.getMyVideos();
    //   }
    // }

    if (video == true) {
      if ((sent / total * 100).toInt() != 100) {
        noti((sent / total * 100).toInt(), rand);
      } else {
        notifications.cancel(rand);
        notifications.show(
          rand,
          fromChat == true ? 'sharkSkills' : 'Uploading Post',
          'Upload Completed',
          NotificationDetails(
            android: AndroidNotificationDetails(
              'DemoTestChannel',
              'High Importance Notifications',
              progress: total,
              icon: 'ic_launcher',
              enableVibration: false,
              importance: Importance.high,
              onlyAlertOnce: true,
              channelShowBadge: false,
            ),
            iOS: const DarwinNotificationDetails(),
          ),
        );
      }
    }
  }

  noti(total, rand, {fromChat = false}) {
    return notifications.show(
      rand,
      fromChat == true ? 'sharkSkills' : 'Uploading Post',
      'Upload in Progress',
      NotificationDetails(
        android: AndroidNotificationDetails(
          'DemoTestChannel',
          'High Importance Notifications',
          progress: total,
          icon: 'ic_launcher',
          enableVibration: false,
          importance: Importance.high,
          showProgress: true,
          onlyAlertOnce: true,
          maxProgress: 100,
          channelShowBadge: false,
        ),
        iOS: const DarwinNotificationDetails(),
      ),
    );
  }

  dynamic returnResponse(Response? response,{bool firstTime = false}) {
    BotToast.closeAllLoading();
    if (response != null) {
      switch (response.statusCode) {
        case 200:
          var responseJson = json.decode(response.data.toString());
          print(responseJson);
          return responseJson;
        case 400:
          if(response.data["message"] is List){
            BotToast.showText(text: response.data["message"][0].toString());
          }else{
            BotToast.showText(text: response.data["message"].toString());
          }

          return response;
        case 401:
          if(firstTime == false){
            Api.singleton.sp.erase();
            Api.singleton.sp.write("isIntro", true);
            Api.singleton.sp.write("guest", false);
            getx.Get.offAllNamed(Routes.selectionScreen);
            BotToast.showText(text: "Your session has been expired");
          }else{
            BotToast.showText(text: response.data["message"].toString());
          }

          return response;
        case 409:
          BotToast.showText(text: response.data["message"].toString());
          return response;
        case 410:
          BotToast.showText(text: "This user is blocked");
          getx.Get.back();
          return response;
        case 406:
          BotToast.showText(text: "This user is deleted");
          getx.Get.back();
          return response;
        case 404:
          BotToast.showText(text: response.data["message"].toString());
          return response;
        case 422:
          BotToast.showText(text: response.data["message"].toString());
          return response;
        case 403:
          BotToast.showText(text: response.data["message"].toString());
          return response;
        case 301:
          BotToast.showText(text: response.data["message"].toString());
          return response;
        case 500:
          BotToast.showText(text: 'Server not responding');
          return response;
        default:
          BotToast.showText(
              text:
                  'Error occurred while Communication with Server with StatusCode : ${response.statusCode}');
          return response;
      }
    }
    BotToast.showText(text: 'Connection Error');
    throw SocketException("No Internet");
  }
}
