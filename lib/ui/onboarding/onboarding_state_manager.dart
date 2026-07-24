import 'package:islami_c19/core/resources/assets_manager.dart';
import 'package:islami_c19/core/resources/strings_manager.dart';
import 'package:islami_c19/ui/onboarding/onboarding_page_model.dart';

class OnboardingStateManager {
  List<OnboardingPageModel> pages = [
    OnboardingPageModel(
      AssetsManager.onboardingImage1,
      StringsManager.onboarding1Title,
      StringsManager.onboarding1Message,
    ),
    OnboardingPageModel(
      AssetsManager.onboardingImage1,
      StringsManager.onboarding1Title + '2',
      StringsManager.onboarding1Message,
    ),
    OnboardingPageModel(
      AssetsManager.onboardingImage1,
      StringsManager.onboarding1Title + '3',
      StringsManager.onboarding1Message,
    ),
  ];

  int currentIndex = 0;
}
