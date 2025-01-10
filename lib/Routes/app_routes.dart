part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const splashScreen = _Paths.splashScreen;
  static const introScreen = _Paths.introScreen;
  static const welcome = _Paths.welcome;
  static const experience = _Paths.experience;
  static const heardAbout = _Paths.heardAbout;
  static const topicLearning = _Paths.topicLearning;

  ///Credentials
  static const signUpScreen = _Paths.signUpScreen;
  static const selectionScreen = _Paths.selectionScreen;
  static const loginScreen = _Paths.loginScreen;
  static const forgotPassword = _Paths.forgotPassword;
  static const resetPassword = _Paths.resetPassword;
  static const otpScreen = _Paths.otpScreen;
  static const editProfile = _Paths.editProfile;
  static const userBadges = _Paths.userBadges;

  ///Dashboard
  static const dashboard = _Paths.dashboard;
  static const courses = _Paths.courses;
  static const achievementProgress = _Paths.achievementProgress;
  static const shop = _Paths.shop;
  static const allOceans = _Paths.allOceans;

  ///Quest
  static const questQA = _Paths.questQA;
  static const completeQuest = _Paths.completeQuest;
  static const quizStart = _Paths.quizStart;
  static const miniQuizStart = _Paths.miniQuizStart;
  static const guideDetails = _Paths.guideDetails;
  static const questQuiz = _Paths.questQuiz;
  static const beforeQuizStart = _Paths.beforeQuizStart;
  static const guideClass = _Paths.guideClass;
}

abstract class _Paths {
  static const splashScreen = '/splashScreen';
  static const introScreen = '/introScreen';
  static const welcome = '/welcome';
  static const experience = '/experience';
  static const heardAbout = '/heardAbout';
  static const topicLearning = '/topicLearning';

  ///Credentials
  static const selectionScreen = '/selectionScreen';
  static const signUpScreen = '/signUpScreen';
  static const loginScreen = '/loginScreen';
  static const forgotPassword = '/forgotPassword';
  static const resetPassword = '/resetPassword';
  static const otpScreen = '/otpScreen';
  static const editProfile = '/editProfile';
  static const userBadges = '/userBadges';

  ///Dashboard
  static const dashboard = '/dashboard';
  static const courses = '/courses';
  static const achievementProgress = '/achievementProgress';
  static const shop = '/shop';
  static const allOceans = '/allOceans';

  ///Quest
  static const questQA = '/questQA';
  static const completeQuest = '/completeQuest';
  static const guideClass = '/guideClass';
  static const guideDetails = '/guideDetails';
  static const quizStart = '/quizStart';
  static const miniQuizStart = '/miniQuizStart';
  static const questQuiz = '/questQuiz';
  static const beforeQuizStart = '/beforeQuizStart';
}
