import 'package:flutter/material.dart';
import 'package:notes_app/custombutton.dart';
import 'package:notes_app/widget/customtextfield.dart';
import 'package:notes_app/widget/customAppbar.dart';

class Editnotebody extends StatelessWidget {
  const  Editnotebody ({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body:Padding(padding: EdgeInsets.symmetric(horizontal: 16,),
   child:   Column (
          children: [

          Customappbar(
            hint:'Edit Notes',
            icon: Icons.check,
          ),
            SizedBox(height: 16,),
      CustomTextfield(
        sum: 1,
        hint: 'Title',

      ),
            SizedBox(height: 23,),
        CustomTextfield(
            sum: 5,
            hint: 'Title',)])));
        }}

