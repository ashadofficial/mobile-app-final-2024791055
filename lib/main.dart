import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
void main() => runApp(const RecipeExplorerApp());
class RecipeExplorerApp extends StatelessWidget {
  const RecipeExplorerApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(title: 'Ashad Recipe Explorer', debugShowCheckedModeBanner: false, theme: AppTheme.lightTheme, home: const SplashScreen());
}
