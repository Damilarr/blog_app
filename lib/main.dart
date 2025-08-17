// lib/main.dart
import 'package:blog_app/screens/author_details_screen.dart';
import 'package:blog_app/screens/post_details_screen.dart';
import 'package:blog_app/screens/authors_screen.dart';
import 'package:blog_app/widgets/common/responsive_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const primary = Color(0xFF6366F1); // Purple/indigo from the image
  static const primaryVariant = Color(0xFF4F46E5);
  static const secondary = Color(0xFF8B5CF6); // Lighter purple accent
  static const background = Color(0xFFFAFAFA);
  static const surface = Colors.white;
  static const error = Color(0xFFD32F2F);
  static const onPrimary = Colors.white;
  static const onSecondary = Colors.white;
  static const onBackground = Color(0xFF212121);
  static const onSurface = Color(0xFF212121);
  static const onError = Colors.white;
  static const brightness = Brightness.light;
}

class AppTextStyles {
  static const heading1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    height: 1.2,
  );

  static const heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    height: 1.3,
  );

  static const body = TextStyle(fontSize: 16, height: 1.5);

  static const caption = TextStyle(fontSize: 12, color: Colors.grey);
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.surface,
      background: AppColors.background,
      error: AppColors.error,
      onPrimary: AppColors.onPrimary,
      onSecondary: AppColors.onSecondary,
      onSurface: AppColors.onSurface,
      onBackground: AppColors.onBackground,
      onError: AppColors.onError,
    ),
    useMaterial3: true,
    textTheme: GoogleFonts.exoTextTheme(ThemeData.light().textTheme),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.onSurface,
      elevation: 0,
      titleTextStyle: GoogleFonts.exo(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: Colors.grey[900]!,
      background: Colors.grey[850]!,
      error: AppColors.error,
      onPrimary: AppColors.onPrimary,
      onSecondary: AppColors.onSecondary,
      onSurface: Colors.white,
      onBackground: Colors.white,
      onError: AppColors.onError,
    ),
    useMaterial3: true,
    textTheme: GoogleFonts.exoTextTheme(ThemeData.dark().textTheme),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.grey[900],
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: GoogleFonts.exo(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ),
  );
}

void main() {
  runApp(
    ProviderScope(
      // Essential: Wrap your app in ProviderScope
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blog App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routes: {
        '/': (context) => ResponsiveNavigation(),
        '/post-details': (context) => PostDetailsScreen(),
        '/authors': (context) => AuthorsScreen(),
        '/author-details': (context) => AuthorDetailsScreen(),
      },
      initialRoute: '/',
      // onUnknownRoute:
      //     (settings) => MaterialPageRoute(builder: (context) =>
      //     PageNotFound()
      //     ),
    );
  }
}
