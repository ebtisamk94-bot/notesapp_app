import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:notes_app/views/editnoteview.dart';
class NotesViewBody extends StatelessWidget {
  const  NotesViewBody({super.key});

  @override

  Widget build(BuildContext context, ){
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context){
          return const Editnoteview();
        }));
      },
  child:     Padding(padding:
  EdgeInsets.only(left: 16,right: 16,bottom: 8),

child: Container(
   padding: EdgeInsets.symmetric(horizontal: 16,vertical:16),
   decoration: BoxDecoration(
     color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    ),

child:    Column(
 crossAxisAlignment: CrossAxisAlignment.end,
        children: [
ListTile(
 title:    Text('Flutter Tips',
    style: TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),),
 subtitle:  Text ('create your frist project with me',
      style: TextStyle(
        fontSize: 26,
        color: Colors.black,
      ),),
  trailing: IconButton(onPressed: (){},
      icon: Icon(
      Icons.delete,
    size: 27,
    color: Colors.black,
        )
    //
  )),
          Padding(padding:EdgeInsets.only(right: 16),
    child:   Text ('may2022',
        style: TextStyle(
          color: Colors.black,
            fontSize: 16,))),

]),
))
);}}
