import 'package:flutter/material.dart';
import '../controllers/instructor_controller.dart';
import '../models/instructor.dart';
import 'instructor_form_view.dart';

class InstructorListView extends StatefulWidget {

  @override
  State<InstructorListView> createState() => _InstructorListViewState();

}

class _InstructorListViewState extends State<InstructorListView> {

  final controller = InstructorController();

  late Future<List<Instructor>> lista;

  @override
  void initState() {

    super.initState();
    lista = controller.listarInstructores();

  }

  void recargar(){

    setState(() {

      lista = controller.listarInstructores();

    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Instructores SENA"),
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {

          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => InstructorFormView())
          );

          recargar();

        },
      ),

      body: FutureBuilder<List<Instructor>>(

        future: lista,

        builder: (context, snapshot) {

          if(!snapshot.hasData){
            return Center(child: CircularProgressIndicator());
          }

          final instructores = snapshot.data!;

          return ListView.builder(

            itemCount: instructores.length,

            itemBuilder: (context, index){

              final i = instructores[index];

              return ListTile(

                title: Text(i.nombre),
                subtitle: Text(i.email),

                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    IconButton(
                      icon: Icon(Icons.edit),
                      onPressed: () async {

                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => InstructorFormView(instructor: i)
                          ),
                        );

                        recargar();
                      },
                    ),

                    IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () async {

                        await controller.eliminarInstructor(i.id!);
                        recargar();

                      },
                    )

                  ],
                ),

              );

            },

          );

        },

      ),

    );

  }

}