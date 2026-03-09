import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/instructor.dart';

class InstructorService {

  final String baseUrl = "https://api-instructores.onrender.com/instructores";

  Future<List<Instructor>> obtenerInstructores() async {

    final response = await http.get(Uri.parse(baseUrl));

    if(response.statusCode == 200){

      List data = json.decode(response.body);

      return data.map((e) => Instructor.fromJson(e)).toList();

    }else{

      throw Exception("Error al cargar instructores");

    }
  }

  Future<void> crearInstructor(Instructor instructor) async {

    await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: json.encode(instructor.toJson()),
    );

  }

  Future<void> actualizarInstructor(Instructor instructor) async {

    await http.put(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: json.encode(instructor.toJson()),
    );

  }

  Future<void> eliminarInstructor(int id) async {

    await http.delete(Uri.parse("$baseUrl/$id"));

  }

}