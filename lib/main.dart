import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pokia_app/core/api/api_services.dart';
import 'package:pokia_app/core/routs/routes.dart';
import 'package:pokia_app/features/authentication/data/repo/login_repo.dart';
import 'package:pokia_app/features/authentication/presentation/login_screen.dart';
import 'package:pokia_app/features/authentication/presentation/signUp_screen.dart';
import 'package:pokia_app/features/authentication/presentation/start_screen.dart';
import 'package:pokia_app/features/dashboard/presentation/screens/home_screen.dart';

late final ApiServices apiService;
late final AuthRepository authRepository;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  apiService = ApiServices();
  await apiService.loadToken();
  authRepository = AuthRepository(apiService);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        title: 'Bookia',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: SplashScreen(),
        onGenerateRoute: (value) {
          switch (value.name) {
            case Routes.loginScreen:
              return MaterialPageRoute(builder: (context) => LoginScreen());
            case Routes.signUpscreen:
              return MaterialPageRoute(builder: (context) => SignupScreen());
            case Routes.splashscreen:
              return MaterialPageRoute(builder: (context) => SplashScreen());
            case Routes.homeScreen:
              return MaterialPageRoute(builder: (context) => HomeScreen());
          }
        },
      ),
    );
  }
}
