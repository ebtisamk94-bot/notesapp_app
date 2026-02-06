import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:notes_app/cubit/add_notes_cubit.dart';
import 'package:notes_app/custombutton.dart';
import 'package:notes_app/widget/customtextfield.dart';

import 'package:notes_app/models/notemodel.dart';

class  AddNoteForm extends StatefulWidget {
  AddNoteForm ({super. key});
  @override
  State <AddNoteForm>  createState () => _AddNoteFormState();}
class _AddNoteFormState extends State<AddNoteForm>{
  final GlobalKey<FormState>Formkey=GlobalKey();
  AutovalidateMode autovalidateMode=AutovalidateMode.disabled;
  String? title,subTitle;

  @override
  Widget build(BuildContext context, ){
    return Form(
        key: Formkey,
        autovalidateMode: autovalidateMode,
        child:
    Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        SizedBox(height: 20),
        CustomTextfield(
          sum: 2,
          hint: 'Title',
          onsaved: (value){
            title =value;
          },
        ),
        SizedBox(height: 16),
        CustomTextfield(
            onsaved: (value){
              subTitle =value;},
          hint: 'Content',
          sum: 5,
        ),
        SizedBox(height: 32),
        BlocBuilder<AddNotesCubit,AddNotesState>(
          builder: (context,state){
       return Custombutton(
          isloading:state is AddNotesLoading ? true :false,
          onTap: (){
            if(Formkey.currentState!.validate()){
               Formkey.currentState!.save();
              var notemodel = NoteModel(
               subtitle: subTitle!, data:  DateTime.now().toString(),color: Colors.blue.value, title: title!);
                  BlocProvider.of<AddNotesCubit>(context).addNote(notemodel);




            }else{ autovalidateMode=AutovalidateMode.always;
            setState((){});
            }
          },
       );
          },
        ),
        SizedBox(height: 10,)
      ],
    ),
    );
  }
}
