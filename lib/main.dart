import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'profile_page.dart';
import 'profile_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: ProfileColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: ProfileColors.background,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const ProfilePage(),
    );
  }
}
