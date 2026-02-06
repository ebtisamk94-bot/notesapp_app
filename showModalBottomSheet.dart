import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/cubit/add_notes_cubit.dart';
import 'package:notes_app/widget/addnoteform.dart';

class ShowModalBottomSheet extends StatelessWidget {
  ShowModalBottomSheet({super. key});
  @override

  Widget build(BuildContext context, ){
    return BlocProvider(
      create: (context) => AddNotesCubit(),
      child:
      Padding(padding :EdgeInsetsGeometry.symmetric(horizontal: 16),

   child: BlocConsumer<AddNotesCubit,AddNotesState>(
     listener:(context,state){
       if(state is AddNotesFailure){
         print('failed ${state.errMessage}');
       }
       if(state is AddNotesSuccess){
        Navigator.pop(context);
       }
     },




         builder:(context,state) {
           return AbsorbPointer(
             absorbing: state is AddNotesLoading ? true : false,
             child: Padding(padding: EdgeInsets.only(
                 left: 16,
                 right: 16,
                 bottom: MediaQuery
                     .of(context)
                     .viewInsets
                     .bottom),

                 child:  SingleChildScrollView(
                   child: AddNoteForm(),

                 )),);
         } )));}}


