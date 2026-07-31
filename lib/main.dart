import 'package:flutter/material.dart';
import 'package:islami_c19/core/resources/routes_manager.dart';
import 'package:islami_c19/ui/hadeth_details/screen/hadeth_details_screen.dart';
import 'package:islami_c19/ui/home/screen/home_screen.dart';
import 'package:islami_c19/ui/onboarding/onboardig_screen.dart';
import 'package:islami_c19/ui/sura_details/screen/sura_details_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/resources/constants_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPrefs = SharedPreferencesAsync();
  bool isOnboardingShown =
      await sharedPrefs.getBool(ConstantsManager.onboardingShowStatusKey) ??
      false;
  print('+++++++++++++++++ $isOnboardingShown');
  runApp(MyApp(isOnboardingShow: isOnboardingShown));
}

class MyApp extends StatelessWidget {
  final bool isOnboardingShow;

  const MyApp({super.key, required this.isOnboardingShow});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      routes: {
        RoutesManager.homeRouteName: (_) => HomeScreen(),
        RoutesManager.hadethDetailsRouteName: (_) => HadethDetailsScreen(),
        RoutesManager.suraDetailsRouteName: (_) => SuraDetailsScreen(),
        RoutesManager.onboardingRouteName: (_) => OnboardingScreen(),
      },
      initialRoute: isOnboardingShow
          ? RoutesManager.homeRouteName
          : RoutesManager.onboardingRouteName,
    );
  }
}
