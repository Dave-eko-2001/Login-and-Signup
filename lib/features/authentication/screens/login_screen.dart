import 'package:flutter/material.dart';
import '../validators/auth_validators.dart';
import '../widgets/auth_widgets.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
 const LoginScreen({super.key});
 static const route='/login';
 @override State<LoginScreen> createState()=>_LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen>{
 final _key=GlobalKey<FormState>(); final _email=TextEditingController(),_password=TextEditingController(); bool _visible=false,_remember=false,_busy=false;
 @override void dispose(){_email.dispose();_password.dispose();super.dispose();}
 Future<void> _submit() async {if(!_key.currentState!.validate())return;setState(()=>_busy=true);await Future<void>.delayed(const Duration(milliseconds:650));if(mounted)setState(()=>_busy=false);}
 @override Widget build(BuildContext context)=>AuthShell(child:Form(key:_key,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 const Text('Sign in to your account',style:TextStyle(fontSize:27,fontWeight:FontWeight.w600,color:Color(0xFF172B45))),const SizedBox(height:8),const Text('Access your organization’s secure workspace.',style:TextStyle(color:Color(0xFF65758B))),const SizedBox(height:30),
 AuthField(label:'Corporate email',controller:_email,keyboardType:TextInputType.emailAddress,validator:AuthValidators.email),const SizedBox(height:20),
 AuthField(label:'Password',controller:_password,validator:(v)=>AuthValidators.required(v,'Password'),obscure:!_visible,suffix:IconButton(tooltip:_visible?'Hide password':'Show password',onPressed:()=>setState(()=>_visible=!_visible),icon:Icon(_visible?Icons.visibility_off_outlined:Icons.visibility_outlined))),
 Row(children:[Checkbox(value:_remember,onChanged:(v)=>setState(()=>_remember=v??false)),const Text('Remember me'),const Spacer(),TextButton(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Contact your administrator to reset your password.'))),child:const Text('Forgot password?'))]),
 const SizedBox(height:12),AuthSubmit(label:'Sign in',busy:_busy,onPressed:_submit),const SizedBox(height:16),SizedBox(width:double.infinity,height:46,child:OutlinedButton(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('SSO demonstration only. No provider is configured.'))),child:const Text('Continue with Single Sign-On (SSO)'))),
 const SizedBox(height:25),Center(child:Wrap(alignment:WrapAlignment.center,crossAxisAlignment:WrapCrossAlignment.center,children:[const Text('New to Northstar? '),TextButton(onPressed:()=>Navigator.pushReplacementNamed(context,SignupScreen.route),child:const Text('Create an account'))])),
 ])));
}
