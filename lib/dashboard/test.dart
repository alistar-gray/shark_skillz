// import 'package:flutter/material.dart';
// import 'package:just_audio/just_audio.dart';

// class AudioPlayerScreen extends StatefulWidget {
//   @override
//   _AudioPlayerScreenState createState() => _AudioPlayerScreenState();
// }

// class _AudioPlayerScreenState extends State<AudioPlayerScreen>
//     with WidgetsBindingObserver {
//   final AudioPlayer _audioPlayer = AudioPlayer();

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     _playAudio();
//   }

//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     _audioPlayer.dispose();
//     super.dispose();
//   }

//   void _playAudio() async {
//     await _audioPlayer.setUrl('https://www.example.com/audio.mp3');
//     _audioPlayer.play();
//   }

//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     if (state == AppLifecycleState.paused) {
//       _audioPlayer.pause(); // Stop or pause audio when app goes to background
//     } else if (state == AppLifecycleState.resumed) {
//       _audioPlayer
//           .play(); // Resume audio if needed when app returns to foreground
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Audio Player")),
//       body: Center(child: Text("Playing Audio")),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';

// class LocationPage extends StatefulWidget {
//   const LocationPage({super.key});

//   @override
//   State<LocationPage> createState() => _LocationPageState();
// }

// class _LocationPageState extends State<LocationPage> {
//   String? _currentAddress;
//   Position? _currentPosition;

//   Future<bool> _handleLocationPermission() async {
//     bool serviceEnabled;
//     LocationPermission permission;
//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       // ignore: use_build_context_synchronously
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//           content: Text(
//               'Location services are disabled. Please enable the services')));
//       return false;
//     }
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         // ignore: use_build_context_synchronously
//         ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Location permissions are denied')));
//         return false;
//       }
//     }
//     if (permission == LocationPermission.deniedForever) {
//       // ignore: use_build_context_synchronously
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//           content: Text(
//               'Location permissions are permanently denied, we cannot request permissions.')));
//       return false;
//     }
//     return true;
//   }

//   Future<void> _getCurrentPosition() async {
//     final hasPermission = await _handleLocationPermission();

//     if (!hasPermission) return;
//     // ignore: deprecated_member_use
//     await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
//         .then((Position position) {
//       setState(() => _currentPosition = position);
//       _getAddressFromLatLng(_currentPosition!);
//     }).catchError((e) {
//       debugPrint(e);
//     });
//   }

//   Future<void> _getAddressFromLatLng(Position position) async {
//     await placemarkFromCoordinates(
//             _currentPosition!.latitude, _currentPosition!.longitude)
//         .then((List<Placemark> placemarks) {
//       Placemark place = placemarks[0];
//       setState(() {
//         _currentAddress =
//             '${place.street}, ${place.subLocality}, ${place.subAdministrativeArea}, ${place.postalCode}';
//       });
//     }).catchError((e) {
//       debugPrint(e);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Location Page")),
//       body: SafeArea(
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text('LAT: ${_currentPosition?.latitude ?? ""}'),
//               Text('LNG: ${_currentPosition?.longitude ?? ""}'),
//               Text('ADDRESS: ${_currentAddress ?? ""}'),
//               const SizedBox(height: 32),
//               ElevatedButton(
//                 onPressed: _getCurrentPosition,
//                 child: const Text("Get Current Location"),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// import 'dart:convert';
// import 'dart:developer';
// import 'dart:math' as math;

// import 'package:flutter/material.dart';
// import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

// /// Generates a cryptographically secure random nonce of the specified length.
// /// Defaults to 32 characters, which is recommended for most use cases.
// String generateNonce([int length = 32]) {
//   final charset =
//       '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
//   final random = math.Random.secure();
//   return List.generate(length, (_) => charset[random.nextInt(charset.length)])
//       .join();
// }

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final _auth = FacebookAuth.instance;
//   String? _nonce;

//   late LoginPageState _state;

//   @override
//   void initState() {
//     super.initState();
//     _init();
//   }

//   Future<void> _init() async {
//     setState(() {
//       _state = LoginLoading();
//     });

//     final accessToken = await _auth.accessToken;

//     if (accessToken != null) {
//       await _getUserProfile(accessToken);
//     } else {
//       setState(() {
//         _state = LoginNotAuthenticated();
//       });
//     }
//   }

//   Future<void> _getUserProfile(AccessToken accessToken) async {
//     if (accessToken is LimitedToken) {
//       log('token nonce: ${accessToken.nonce}');
//       log('_nonce: $_nonce');
//     } else {
//       log('accessToken is ClassicToken');
//     }

//     final data = await _auth.getUserData();
//     if (data.isEmpty) {
//       await _logout();
//       return;
//     }

//     setState(() {
//       _state = LoginSuccessful(
//         User(
//           userId: data['id'],
//           accessToken: accessToken,
//           name: data['name'],
//           pictureProfile: data['picture']?['data']?['url'],
//           email: data['email'],
//         ),
//       );
//     });
//   }

//   Future<void> _logout() async {
//     await _auth.logOut();

//     setState(() {
//       _state = LoginNotAuthenticated();
//     });
//   }

//   Future<void> _login() async {
//     _nonce = generateNonce();

//     setState(() {
//       _state = LoginLoading();
//     });
//     final result = await _auth.login(
//       loginTracking: LoginTracking.limited,
//       nonce: _nonce,
//     );

//     switch (result.status) {
//       case LoginStatus.success:
//         await _getUserProfile(result.accessToken!);
//       case LoginStatus.cancelled:
//       case _:
//         log(
//           '${result.status.name}: ${result.message}',
//         );
//         setState(() {
//           _state = LoginNotAuthenticated();
//         });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SizedBox(
//         width: double.infinity,
//         height: double.infinity,
//         child: SafeArea(
//           child: Center(
//             child: switch (_state) {
//               LoginLoading() => CircularProgressIndicator(),
//               LoginNotAuthenticated() => ElevatedButton(
//                   onPressed: _login,
//                   child: Text('Login'),
//                 ),
//               LoginSuccessful(user: final user) => ListView(
//                   padding: EdgeInsets.all(20),
//                   children: [
//                     ElevatedButton(
//                       onPressed: _logout,
//                       child: Text('Log Out'),
//                     ),
//                     Text(
//                       prettyPrint(
//                         user.toJson(),
//                       ),
//                     ),
//                   ],
//                 ),
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Abstract base class representing login page states
// sealed class LoginPageState {}

// // State representing the login page is loading
// class LoginLoading extends LoginPageState {}

// // State representing the user is not logged in
// class LoginNotAuthenticated extends LoginPageState {}

// // State representing the user is successfully logged in
// class LoginSuccessful extends LoginPageState {
//   final User user;

//   LoginSuccessful(this.user);
// }

// class User {
//   final String userId;
//   final AccessToken accessToken;
//   final String name;
//   final String? pictureProfile;
//   final String? email;

//   User({
//     required this.userId,
//     required this.accessToken,
//     required this.name,
//     required this.pictureProfile,
//     required this.email,
//   });

//   Map<String, dynamic> toJson() => {
//         'userId': userId,
//         'name': name,
//         'accessToken': accessToken.toJson(),
//         'pictureProfile': pictureProfile,
//         'email': email,
//       };
// }

// String prettyPrint(Map json) {
//   JsonEncoder encoder = new JsonEncoder.withIndent('  ');
//   String pretty = encoder.convert(json);
//   return pretty;
// }
// import UIKit
// import Flutter

// @main
// @objc class AppDelegate: FlutterAppDelegate {
//   override func application(
//     _ application: UIApplication,
//     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//   ) -> Bool {
//     GeneratedPluginRegistrant.register(with: self)
//     return super.application(application, didFinishLaunchingWithOptions: launchOptions)
//   }
// }
// # Uncomment this line to define a global platform for your project
// platform :ios, '15.0'

// # CocoaPods analytics sends network stats synchronously affecting flutter build latency.
// ENV['COCOAPODS_DISABLE_STATS'] = 'true'

// project 'Runner', {
//   'Debug' => :debug,
//   'Profile' => :release,
//   'Release' => :release,
// }

// def flutter_root
//   generated_xcode_build_settings_path = File.expand_path(File.join('..', 'Flutter', 'Generated.xcconfig'), __FILE__)
//   unless File.exist?(generated_xcode_build_settings_path)
//     raise "#{generated_xcode_build_settings_path} must exist. If you're running pod install manually, make sure flutter pub get is executed first"
//   end

//   File.foreach(generated_xcode_build_settings_path) do |line|
//     matches = line.match(/FLUTTER_ROOT\=(.*)/)
//     return matches[1].strip if matches
//   end
//   raise "FLUTTER_ROOT not found in #{generated_xcode_build_settings_path}. Try deleting Generated.xcconfig, then run flutter pub get"
// end

// require File.expand_path(File.join('packages', 'flutter_tools', 'bin', 'podhelper'), flutter_root)

// flutter_ios_podfile_setup

// target 'Runner' do
//   use_frameworks!
//   use_modular_headers!

//   flutter_install_all_ios_pods File.dirname(File.realpath(__FILE__))
//   target 'RunnerTests' do
//     inherit! :search_paths
//   end
//   pod 'FacebookCore'
// end

// post_install do |installer|
//   installer.pods_project.targets.each do |target|
//     flutter_additional_ios_build_settings(target)
//   end
// end
    
// AppDelegate.swift
