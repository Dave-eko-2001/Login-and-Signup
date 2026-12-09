import 'package:flutter/material.dart';
import '../validators/auth_validators.dart';
import '../widgets/auth_widgets.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
 const SignupScreen({super.key});
 static const route='/signup';
 @override State<SignupScreen> createState()=>_SignupScreenState();
}
class _SignupScreenState extends State<SignupScreen>{
 final _key=GlobalKey<FormState>(); final _first=TextEditingController(),_last=TextEditingController(),_email=TextEditingController(),_org=TextEditingController(),_password=TextEditingController(),_confirm=TextEditingController();
 bool _visible=false,_accepted=false,_busy=false;
 @override void dispose(){for(final c in [_first,_last,_email,_org,_password,_confirm]){c.dispose();}super.dispose();}
 Future<void> _submit() async {if(!_key.currentState!.validate())return;if(!_accepted){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Accept the terms and privacy policy to continue.')));return;}setState(()=>_busy=true);await Future<void>.delayed(const Duration(milliseconds:650));if(mounted){setState(()=>_busy=false);ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Demo only: no account was created.')));}}
 int get _strength {final p=_password.text;return [p.length>=10,p.contains(RegExp(r'[A-Z]')),p.contains(RegExp(r'[0-9]')),p.contains(RegExp(r'[^A-Za-z0-9]'))].where((x)=>x).length;}
 @override Widget build(BuildContext context)=>AuthShell(child:Form(key:_key,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 const Text('Create your account',style:TextStyle(fontSize:27,fontWeight:FontWeight.w600,color:Color(0xFF172B45))),const SizedBox(height:8),const Text('Set up secure access for your organization.',style:TextStyle(color:Color(0xFF65758B))),const SizedBox(height:26),
 Row(children:[Expanded(child:AuthField(label:'First name',controller:_first,validator:(v)=>AuthValidators.required(v,'First name'))),const SizedBox(width:14),Expanded(child:AuthField(label:'Last name',controller:_last,validator:(v)=>AuthValidators.required(v,'Last name')))]),const SizedBox(height:16),
 AuthField(label:'Corporate email',controller:_email,keyboardType:TextInputType.emailAddress,validator:AuthValidators.email),const SizedBox(height:16),AuthField(label:'Organization / Company',controller:_org,validator:(v)=>AuthValidators.required(v,'Organization')),const SizedBox(height:16),
 AuthField(label:'Password',controller:_password,validator:AuthValidators.password,obscure:!_visible,onChanged:(_)=>setState((){}),suffix:IconButton(tooltip:_visible?'Hide password':'Show password',onPressed:()=>setState(()=>_visible=!_visible),icon:Icon(_visible?Icons.visibility_off_outlined:Icons.visibility_outlined))),
 const SizedBox(height:8),Row(children:List.generate(4,(i)=>Expanded(child:Container(margin:const EdgeInsets.only(right:5),height:4,color:i<_strength?(_strength<2?Colors.orange:const Color(0xFF25805A)):const Color(0xFFD8E0E9))))),const SizedBox(height:5),Text(_strength<2?'Password strength: weak':_strength<4?'Password strength: fair':'Password strength: strong',style:const TextStyle(fontSize:12,color:Color(0xFF65758B))),const SizedBox(height:14),
 AuthField(label:'Confirm password',controller:_confirm,validator:(v)=>v!=_password.text?'Passwords do not match.':null,obscure:!_visible),const SizedBox(height:12),
 CheckboxListTile(contentPadding:EdgeInsets.zero,controlAffinity:ListTileControlAffinity.leading,value:_accepted,onChanged:(v)=>setState(()=>_accepted=v??false),title:const Text('I accept the Terms of Service and Privacy Policy.',style:TextStyle(fontSize:12))),
 const SizedBox(height:8),AuthSubmit(label:'Create account',busy:_busy,onPressed:_submit),const SizedBox(height:18),Center(child:Wrap(alignment:WrapAlignment.center,crossAxisAlignment:WrapCrossAlignment.center,children:[const Text('Already have an account? '),TextButton(onPressed:()=>Navigator.pushReplacementNamed(context,LoginScreen.route),child:const Text('Sign in'))])),
 ])));
}
