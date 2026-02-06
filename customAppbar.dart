
import 'package:notes_app/views/notes_view.dart';

import 'package:notes_app/widget/Listviewnotes.dart';
import 'package:notes_app/widget/notesview_body.dart';
import 'package:notes_app/widget/notesview_body.dart';

import 'package:flutter/material.dart';
class Customappbar extends StatelessWidget {
  const  Customappbar({super.key,required this.hint,required this.icon});

final String hint;
final IconData icon;




  @override
  Widget build(BuildContext context) {
    return Row(
children: [
SizedBox(height: 100,),
Text(hint,
style: TextStyle(
fontSize: 22,),),
    Spacer(),
    Icon(icon),]);}}