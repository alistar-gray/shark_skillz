import 'package:get/get.dart';
import 'package:sharkSkills/Credentials/controller/credentialBinding.dart';
import 'package:sharkSkills/Credentials/view/editProfile.dart';
import 'package:sharkSkills/Credentials/view/forgotPassword.dart';
import 'package:sharkSkills/Credentials/view/loginScreen.dart';
import 'package:sharkSkills/Credentials/view/otpScreen.dart';
import 'package:sharkSkills/Credentials/view/resetPassword.dart';
import 'package:sharkSkills/Credentials/view/selectionScreen.dart';
import 'package:sharkSkills/Credentials/view/signUpScreen.dart';
import 'package:sharkSkills/dashboard/data/dashboardBinding.dart';
import 'package:sharkSkills/dashboard/view/achievementProgress.dart';
import 'package:sharkSkills/dashboard/view/allOceans.dart';
import 'package:sharkSkills/dashboard/view/badges.dart';
import 'package:sharkSkills/dashboard/view/courses.dart';
import 'package:sharkSkills/dashboard/view/dashboard.dart';
import 'package:sharkSkills/dashboard/view/guideClass.dart';
import 'package:sharkSkills/dashboard/view/guideDetails.dart';
import 'package:sharkSkills/dashboard/view/quest/view/beforeQuizStart.dart';
import 'package:sharkSkills/dashboard/view/quest/view/completeQuest.dart';
import 'package:sharkSkills/dashboard/view/quest/view/questQuiz.dart';
import 'package:sharkSkills/dashboard/view/quest/view/quizStart.dart';
import 'package:sharkSkills/dashboard/view/shop.dart';
import 'package:sharkSkills/intro/data/introBinding.dart';
import 'package:sharkSkills/intro/experience.dart';
import 'package:sharkSkills/intro/hearedAbout.dart';
import 'package:sharkSkills/intro/introScreen.dart';
import 'package:sharkSkills/intro/topicLearning.dart';
import 'package:sharkSkills/intro/welcome.dart';
import 'package:sharkSkills/splashScreen.dart';

import '../dashboard/test.dart';
import '../dashboard/view/quest/view/miniQuestStart.dart';
part 'app_routes.dart';

class AppPages {
  AppPages._();
  static const initial = Routes.splashScreen;
  static final routes = [
    GetPage(name: _Paths.splashScreen, page: () => SplashScreen()),
    GetPage(name: _Paths.introScreen, page: () => IntroScreen()),
    GetPage(
        name: _Paths.welcome, page: () => Welcome(), binding: IntroBinding()),
    GetPage(name: _Paths.heardAbout, page: () => HeardAbout()),
    GetPage(name: _Paths.experience, page: () => Experience()),
    GetPage(name: _Paths.topicLearning, page: () => TopicLearning()),

    ///Credentials
    GetPage(
        name: _Paths.signUpScreen,
        page: () => SignUpScreen(),
        binding: CredentialBinding()),
    GetPage(
        name: _Paths.loginScreen,
        page: () => LoginScreen(),
        binding: CredentialBinding()),
    GetPage(
        name: _Paths.selectionScreen,
        page: () => SelectionScreen(),
        binding: CredentialBinding()),
    GetPage(name: _Paths.forgotPassword, page: () => ForgotPassword()),
    GetPage(name: _Paths.resetPassword, page: () => ResetPassword()),
    GetPage(
        name: _Paths.otpScreen,
        page: () => OTPScreen(),
        binding: CredentialBinding()),
    GetPage(
        name: _Paths.editProfile,
        page: () => EditProfile(),
        binding: DashboardBinding()),
    GetPage(
        name: _Paths.userBadges,
        page: () => UserBadges(),
        binding: DashboardBinding()),

    ///\
    GetPage(
        name: _Paths.dashboard,
        page: () => Dashboard(),
        binding: DashboardBinding()),
    GetPage(name: _Paths.courses, page: () => Courses()),
    GetPage(name: _Paths.shop, page: () => Shop()),
    GetPage(name: _Paths.allOceans, page: () => AllOceans()),
    GetPage(
        name: _Paths.achievementProgress, page: () => AchievementProgress()),

    ///Quest
    // GetPage(name: _Paths.questQA, page: () => QuestQA()),
    GetPage(name: _Paths.completeQuest, page: () => CompleteQuest()),
    GetPage(name: _Paths.guideClass, page: () => GuideClass()),
    GetPage(name: _Paths.guideDetails, page: () => GuideDetails()),
    GetPage(name: _Paths.quizStart, page: () => QuizStart()),
    GetPage(name: _Paths.miniQuizStart, page: () => MiniQuestStart()),
    GetPage(name: _Paths.questQuiz, page: () => QuestQuiz()),
    GetPage(name: _Paths.beforeQuizStart, page: () => BeforeQuizStart()),
  ];
}
