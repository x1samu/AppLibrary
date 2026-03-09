import 'package:flutter/material.dart';
import '../controllers/instructor_controller.dart';
import '../models/instructor.dart';

class InstructorFormView extends StatefulWidget {

  final Instructor? instructor;

  InstructorFormView({this.instructor});

  @override
  State<InstructorFormView> createState() => _InstructorFormViewState();

}

class _InstructorFormViewState extends State<InstructorFormView> {

  final controller = InstructorController();

  final cedulaController = TextEditingController();
  final nombreController = TextEditingController();
  final telefonoController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void initState() {

    super.initState();

    if(widget.instructor != null){

      cedulaController.text = widget.instructor!.cedula.toString();
      nombreController.text = widget.instructor!.nombre;
      telefonoController.text = widget.instructor!.telefono;
      emailController.text = widget.instructor!.email;

    }

  }

  void guardar() async {

    final instructor = Instructor(
      id: widget.instructor?.id,
      cedula: int.parse(cedulaController.text),
      nombre: nombreController.text,
      telefono: telefonoController.text,
      email: emailController.text,
    );

    await controller.guardarInstructor(instructor);

    Navigator.pop(context);

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Formulario Instructor"),
      ),

      body: Padding(

        padding: EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(
              controller: cedulaController,
              decoration: InputDecoration(labelText: "Cédula"),
            ),

            TextField(
              controller: nombreController,
              decoration: InputDecoration(labelText: "Nombre"),
            ),

            TextField(
              controller: telefonoController,
              decoration: InputDecoration(labelText: "Teléfono"),
            ),

            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            ),

            SizedBox(height:20),

            ElevatedButton(
              onPressed: guardar,
              child: Text("Guardar"),
            )

          ],

        ),

      ),

    );

  }

}