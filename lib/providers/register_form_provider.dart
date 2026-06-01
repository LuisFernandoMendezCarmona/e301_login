import 'package:flutter/material.dart';

class RegisterFormProvider extends ChangeNotifier{
GlobalKey<FormState> formKey = GlobalKey<FormState>();
String email = '';
String password = '';
String name = '';

validateForm(){
if(formKey.currentState!.validate()){
  print("Form valid...login");
  print("Email: $email | Password: $password | Nombre: $name");
  
}else{
  print("Form no valid!");
}
}
}