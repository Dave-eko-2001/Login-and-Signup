abstract final class AuthValidators {
 static String? required(String? v,String label)=>v==null||v.trim().isEmpty?'$label is required.':null;
 static String? email(String? v){final m=required(v,'Email');if(m!=null)return m;return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(v!.trim())?null:'Enter a valid work email address.';}
 static String? password(String? v){final m=required(v,'Password');if(m!=null)return m;return v!.length>=10?null:'Use at least 10 characters.';}
}
