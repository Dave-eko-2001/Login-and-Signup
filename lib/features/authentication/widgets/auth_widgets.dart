import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class AuthShell extends StatelessWidget {
 const AuthShell({required this.child,super.key});
 final Widget child;
 @override Widget build(BuildContext context)=>LayoutBuilder(builder:(context,size){
  final wide=size.maxWidth>=900;
  return Scaffold(body:SafeArea(child:wide?Row(children:[Expanded(flex:5,child:Container(color:AppTheme.navy,padding:const EdgeInsets.all(48),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Row(children:[Icon(Icons.account_tree_outlined,color:Colors.white),SizedBox(width:12),Text('NORTHSTAR',style:TextStyle(color:Colors.white,letterSpacing:2,fontWeight:FontWeight.bold))]),const Spacer(),const Text('Identity built\nfor business.',style:TextStyle(color:Colors.white,fontSize:42,height:1.2,fontWeight:FontWeight.w600)),const SizedBox(height:18),const Text('A secure, unified workspace for the people and systems that move your organization forward.',style:TextStyle(color:Color(0xFFCBD5E1),fontSize:16,height:1.6)),const Spacer(),const Text('© 2026 Northstar Identity  ·  Privacy  ·  Security',style:TextStyle(color:Color(0xFF9AA9BC),fontSize:11))]))),Expanded(flex:6,child:Center(child:SingleChildScrollView(padding:const EdgeInsets.all(48),child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:440),child:child))))]):SingleChildScrollView(padding:const EdgeInsets.all(24),child:Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:460),child:child)))));
 });
}
class AuthField extends StatelessWidget {
 const AuthField({required this.label,required this.controller,this.validator,this.keyboardType,this.obscure=false,this.suffix,this.onChanged,super.key});
 final String label; final TextEditingController controller; final String? Function(String?)? validator; final TextInputType? keyboardType; final bool obscure; final Widget? suffix; final ValueChanged<String>? onChanged;
 @override Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(label,style:const TextStyle(color:AppTheme.ink,fontWeight:FontWeight.w600,fontSize:13)),const SizedBox(height:7),TextFormField(controller:controller,validator:validator,keyboardType:keyboardType,obscureText:obscure,onChanged:onChanged,decoration:InputDecoration(suffixIcon:suffix))]);
}
class AuthSubmit extends StatelessWidget {
 const AuthSubmit({required this.label,required this.busy,required this.onPressed,super.key}); final String label; final bool busy; final VoidCallback onPressed;
 @override Widget build(BuildContext context)=>SizedBox(width:double.infinity,height:48,child:FilledButton(onPressed:busy?null:onPressed,style:FilledButton.styleFrom(backgroundColor:AppTheme.blue,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(5))),child:busy?const SizedBox.square(dimension:18,child:CircularProgressIndicator(strokeWidth:2,color:Colors.white)):Text(label)));
}
