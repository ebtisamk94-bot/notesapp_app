import 'package:notes_app/views/notes_view.dart';

import 'package:notes_app/widget/Listviewnotes.dart';
import 'package:notes_app/widget/customAppbar.dart';
import 'package:notes_app/widget/notesview_body.dart';
import 'package:notes_app/widget/notesview_body.dart';

import 'package:flutter/material.dart';
class Notesitem extends StatelessWidget {
  const  Notesitem({super.key});


        @override
        Widget build(BuildContext context) {
      return Scaffold(

        body:
        Column (
          children: [
       Padding(padding: EdgeInsets.symmetric(horizontal: 16,),
child:  Customappbar(
  hint: 'Note',
  icon: Icons.search,
),),

            Listviewnotes(),


            //     L
          ],
        ),


        // iconTheme:   Icon(Icons.search),
      );
    }}
