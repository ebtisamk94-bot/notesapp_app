import 'package:flutter/material.dart';
import 'package:notes_app/widget/notesview_body.dart';
class Listviewnotes extends StatelessWidget {
const  Listviewnotes({super.key});


@override

Widget build(BuildContext context, ){
return


Expanded(child:ListView.builder(


itemBuilder: (context,index){
return NotesViewBody();
}
));}}