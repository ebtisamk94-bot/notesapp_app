import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/widget/constant.dart';

class CustomTextfield extends StatelessWidget {
  CustomTextfield({super. key,required this.sum, required this.hint, this.onsaved,});
   final int sum;
   final String hint;
    final  void Function(String?)? onsaved;
  @override

  Widget build(BuildContext context, ){
    return  TextFormField(
      onSaved:onsaved,
      maxLines: sum,
      validator: (value){
        if(value ?.isEmpty ?? true){
          return 'Field is required';
        }
        else{return null;}
      },
      decoration:InputDecoration(

        hintText: hint,
       hintStyle:TextStyle( color: KprimaryColor
       ),
       border :OutlineInputBorder(borderRadius: BorderRadius.circular(8),
       borderSide: BorderSide(color: Color(0xff62FCD7)),

       )),
    );}}