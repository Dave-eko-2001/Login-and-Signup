import 'package:flutter/material.dart';
abstract final class AppTheme {
 static const navy=Color(0xFF10233F), blue=Color(0xFF1769AA), ink=Color(0xFF172B45), muted=Color(0xFF65758B), line=Color(0xFFD8E0E9), canvas=Color(0xFFF4F7FA);
 static ThemeData get light => ThemeData(useMaterial3:true,scaffoldBackgroundColor:canvas,colorScheme:ColorScheme.fromSeed(seedColor:blue,primary:blue,surface:Colors.white,error:const Color(0xFFB42318)),inputDecorationTheme:InputDecorationTheme(filled:true,fillColor:Colors.white,contentPadding:const EdgeInsets.symmetric(horizontal:14,vertical:15),border:OutlineInputBorder(borderRadius:BorderRadius.circular(5),borderSide:const BorderSide(color:line)),enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(5),borderSide:const BorderSide(color:line)),focusedBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(5),borderSide:const BorderSide(color:blue,width:1.5))));
}
