import '../models/instructor.dart';
import '../services/instructor_service.dart';

class InstructorController {

  final InstructorService service = InstructorService();

  Future<List<Instructor>> listarInstructores(){

    return service.obtenerInstructores();

  }

  Future<void> guardarInstructor(Instructor instructor){

    if(instructor.id == null){

      return service.crearInstructor(instructor);

    }else{

      return service.actualizarInstructor(instructor);

    }

  }

  Future<void> eliminarInstructor(int id){

    return service.eliminarInstructor(id);

  }

}