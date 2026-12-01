import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:flutter_application_1/constants.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: appName,
        // Black theme with red accents.
        theme: ThemeData(
          brightness: Brightness.dark,
          fontFamily: 'Frutiger',
          colorScheme: ColorScheme.fromSeed(
            seedColor: fbPrimary,
            brightness: Brightness.dark,
            primary: fbPrimary,
            secondary: fbSecondary,
            surface: fbDarkPrimary,
          ),
          scaffoldBackgroundColor: fbDarkPrimary,
          cardTheme: const CardThemeData(color: fbLightPrimary),
          dividerColor: Colors.white12,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
