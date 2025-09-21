// import 'package:fitness_app/screens/carddetails.dart';
import 'package:fitness_app/screens/carddetails.dart';
import 'package:fitness_app/screens/cards.dart';
import 'package:fitness_app/screens/gymdetailed.dart';
import 'package:fitness_app/screens/gymlistpage.dart';
import 'package:fitness_app/screens/home/homescreen.dart';
import 'package:get/get.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    // GetPage(
    //   name: AppRoutes.splash,
    //   page: () => const SplashScreen(),
    // ),
    GetPage(
      name: AppRoutes.home,
      page: () =>  FitnessAppHome(),
    ),
    GetPage(
      name: AppRoutes.gymlist,
      page: () =>  GymsListingPage(),
    ),
    GetPage(
      name: AppRoutes.gymdetails,
      page: () => GymDetailsPage(),
    ),
    GetPage(
      name: AppRoutes.cardList,
      page: () => CardsPage(),
    ),
    GetPage(
      name: AppRoutes.cardDetails,
      page: () => GetFitCardScreen(),
    ),
  ];
}
