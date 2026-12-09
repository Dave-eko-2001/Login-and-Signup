import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/authentication/screens/login_screen.dart';
import 'features/authentication/screens/signup_screen.dart';
class EnterpriseAuthApp extends StatelessWidget {
 const EnterpriseAuthApp({super.key});
 @override Widget build(BuildContext context) => MaterialApp(title: 'Northstar Identity',debugShowCheckedModeBanner:false,theme:AppTheme.light,initialRoute:LoginScreen.route,routes:{LoginScreen.route:(_)=>const LoginScreen(),SignupScreen.route:(_)=>const SignupScreen()});
}
