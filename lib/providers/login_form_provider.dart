import 'package:flutter/material.dart';

class LoginFormProvider extends ChangeNotifier{
GlobalKey<FormState> formKey = GlobalKey<FormState>();
String email = '';
String password = '';

bool validateForm(){
if(formKey.currentState!.validate()){

  //print("Form valid...login");
  //print("Email: $email | Password: $password");
  return true;
}else{
  //print("Form no valid!");
  return false;
}
}
}