class Instructor {

  int? id;
  int cedula;
  String nombre;
  String telefono;
  String email;

  Instructor({
    this.id,
    required this.cedula,
    required this.nombre,
    required this.telefono,
    required this.email
  });

  factory Instructor.fromJson(Map<String, dynamic> json) {
    return Instructor(
      id: json['id'],
      cedula: json['cedula'],
      nombre: json['nombre'],
      telefono: json['telefono'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "cedula": cedula,
      "nombre": nombre,
      "telefono": telefono,
      "email": email
    };
  }
}