import 'package:flutter/material.dart';
import 'package:rmoz_app/features/auth/presentation/pages/login_screen.dart';
import 'package:rmoz_app/features/auth/presentation/pages/register_screen.dart';
import 'package:rmoz_app/features/onboarding/presentation/ob_features_one.dart';
import 'package:rmoz_app/features/onboarding/presentation/pages/ob_features_tow.dart';

import '../../features/onboarding/presentation/pages/welcome_page.dart';
import '../../features/onboarding/presentation/pages/features_page.dart';
import '../../features/onboarding/presentation/pages/how_it_works_page.dart';

import '../../features/learning/presentation/pages/voice_to_text_page.dart';
import '../../features/learning/presentation/pages/sign_to_text_page.dart';
import '../../features/learning/presentation/pages/letters_grid_page.dart';
import '../../features/learning/presentation/pages/categories_page.dart';
import '../../features/learning/presentation/pages/numbers_page.dart';
import '../../features/learning/presentation/pages/family_page.dart';

class AppRoutes {
  static const welcome = '/welcome';
  static const features = '/features';
  static const howItWorks = '/how-it-works';
  static const login = '/login';
  static const register = '/register';
  static const voiceToText = '/voice-to-text';
  static const signToText = '/sign-to-text';
  static const lettersGrid = '/letters-grid';
  static const categories = '/categories';
  static const numbers = '/numbers';
  static const family = '/family';
  static const obFeaturesOne = '/obFeaturesOne';
  static const obFeaturesTow = '/obFeaturesTow';

  static Map<String, WidgetBuilder> get routes => {
    welcome: (_) => const WelcomePage(),
    features: (_) => const FeaturesPage(),
    obFeaturesOne: (_) => const ObFeaturesOne(),
    obFeaturesTow: (_) => const ObFeaturesTow(),
    howItWorks: (_) => const HowItWorksPage(),

    login: (_) => const LoginScreen(),
    register: (_) => const RegisterScreen(),

    voiceToText: (_) => const VoiceToTextPage(),
    signToText: (_) => const SignToTextPage(),
    lettersGrid: (_) => const LettersGridPage(),
    categories: (_) => const CategoriesPage(),
    numbers: (_) => const NumbersPage(),
    family: (_) => const FamilyPage(),
  };
}
