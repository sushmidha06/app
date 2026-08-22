import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/main_navigation.dart';
import 'services/session.dart';
import 'theme/app_colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Session.instance.restore();
  runApp(const PatientApp());
}

class PatientApp extends StatelessWidget {
  const PatientApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Session.instance,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Patient Care',
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: AppColors.bgMain,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primaryTeal,
              primary: AppColors.primaryTeal,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.bgCard,
              foregroundColor: AppColors.textPrimaryHeading,
              elevation: 0,
            ),
          ),
          home: Session.instance.isLoggedIn
              ? const MainNavigation()
              : const LoginPage(),
        );
      },
    );
  }
}
