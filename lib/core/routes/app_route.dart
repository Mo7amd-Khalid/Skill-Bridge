import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skill_bridge/core/di/di.dart';
import 'package:skill_bridge/core/routes/routes.dart';
import 'package:skill_bridge/features/authentication/presentation/forget_password/forget_password_screen.dart';
import 'package:skill_bridge/features/authentication/presentation/login/login_screen.dart';
import 'package:skill_bridge/features/authentication/presentation/register/check_email_verification.dart';
import 'package:skill_bridge/features/authentication/presentation/register/email_and_password.dart';
import 'package:skill_bridge/features/discover/presentation/discover_screen.dart';
import 'package:skill_bridge/features/conversations_and_chats/data/models/chat_model.dart';
import 'package:skill_bridge/features/conversations_and_chats/presentation/chat_screen/chat_screen.dart';
import 'package:skill_bridge/features/onboarding/presentation/onboarding_screen.dart';
import 'package:skill_bridge/features/project_management/presentation/create_project/create_project_screen.dart';
import 'package:skill_bridge/features/project_management/presentation/project_details/project_details_screen.dart';
import 'package:skill_bridge/features/splash/presentation/splash_screen.dart';
import '../../features/authentication/presentation/register/contributor_data.dart';
import '../../features/authentication/presentation/register/cubit/cubit.dart';
import '../../features/contributor_management/data/models/collaborator_model.dart';
import '../../features/contributor_management/presentation/contributor_details/contributor_details_screen.dart';
import '../../features/main_layout/presentation/main_layout_screen.dart';
import '../../features/project_management/data/models/project_model.dart';


abstract class AppRouter {
  static Route generateRoute(RouteSettings settings) {
    if (kDebugMode) {
      print('Navigating to: ${settings.name}');
    }

    final uri = Uri.parse(settings.name ?? '/');

    switch (uri.path) {
      case Routes.splashScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const SplashScreen(),
        );

      case Routes.onboardingScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const OnboardingScreen(),
        );

      case Routes.loginScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => LoginScreen(),
        );

      case Routes.registerScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => EmailAndPasswordScreen(),
        );
        case Routes.checkVerificationScreen:
          return MaterialPageRoute(
          settings: settings,
          builder: (context) => BlocProvider.value(
            value: (settings.arguments ?? getIt<RegisterCubit>()) as RegisterCubit,
              child: CheckEmailVerification()
          ),
        );
        case Routes.setContributorDataScreen:
          return MaterialPageRoute(
          settings: settings,
          builder: (context) => BlocProvider.value(
              value: (settings.arguments ?? getIt<RegisterCubit>()) as RegisterCubit,
              child: ContributorData()
          ),
        );
      case Routes.forgetPasswordScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => ForgetPasswordScreen(),
        );
      case Routes.mainLayoutScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => MainLayoutScreen(),
        );
      case Routes.projectDetailsScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => ProjectDetailsScreen(project: settings.arguments as ProjectModel,),
        );
      case Routes.contributorDetailsScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => ContributorDetailsScreen(contributor: settings.arguments as ContributorModel,),
        );
      case Routes.discoverScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => DiscoverScreen(),
        );
      case Routes.createProjectScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => CreateProjectScreen(),
        );
      case Routes.chatScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => ChatScreen(chat: settings.arguments as ChatModel),
        );
      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) =>
              const Scaffold(body: Center(child: Text('404 - Page Not Found'))),
        );
    }
  }
}
