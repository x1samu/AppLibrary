// Importa los componentes visuales de Flutter (botones, textos, formularios, etc.)
import 'package:flutter/material.dart';

// Importa el controlador que maneja las operaciones con los libros
import '../controllers/book_controller.dart';

// Importa el modelo Book donde están los datos del libro
import '../models/book.dart';


// Clase principal de la pantalla del formulario
// StatefulWidget se usa porque la pantalla puede cambiar su estado
// (por ejemplo cuando se escribe en los campos o se actualiza la imagen)
class BookFormView extends StatefulWidget {

  // Variable opcional que recibe un libro
  // Si viene un libro significa que se va a EDITAR
  // Si es null significa que se va a CREAR uno nuevo
  final Book? book;

  // Constructor
  BookFormView({this.book});

  @override
  State<BookFormView> createState() => _BookFormViewState();
}


// Clase que maneja el estado de la pantalla
class _BookFormViewState extends State<BookFormView> {

  // Llave del formulario para validar los campos
  final _formKey = GlobalKey<FormState>();

  // Controladores de los campos de texto
  // Sirven para leer o modificar el texto ingresado
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _photoUrlController = TextEditingController();
  final _yearController = TextEditingController();

  // Instancia del controlador que maneja guardar libros
  final controller = BookController();


  // Este método se ejecuta cuando la pantalla inicia
  @override
  void initState() {
    super.initState();

    // Si el libro no es null significa que estamos EDITANDO
    if (widget.book != null) {

      // Se cargan los datos del libro en los campos del formulario
      _titleController.text = widget.book!.title;
      _authorController.text = widget.book!.author;
      _descriptionController.text = widget.book!.description;
      _photoUrlController.text = widget.book!.photoUrl;
      _yearController.text = widget.book!.year.toString();
    }
  }


  // Este método se ejecuta cuando la pantalla se destruye
  // Sirve para liberar memoria
  @override
  void dispose() {

    // Se eliminan los controladores
    _titleController.dispose();
    _authorController.dispose();
    _descriptionController.dispose();
    _photoUrlController.dispose();
    _yearController.dispose();

    super.dispose();
  }


  // Método que construye toda la interfaz visual
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Barra superior de la pantalla
      appBar: AppBar(

        // Cambia el título dependiendo si es nuevo o edición
        title: Text(widget.book == null ? "Nuevo Libro" : "Editar Libro"),

        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),

      // Permite hacer scroll si el formulario es largo
      body: SingleChildScrollView(

        // Espaciado alrededor del formulario
        padding: EdgeInsets.all(16),

        child: Form(

          // Se conecta la llave del formulario
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [

              // ---------- CAMPO TITULO ----------
              TextFormField(

                // Controlador del campo
                controller: _titleController,

                decoration: InputDecoration(
                  labelText: "Título del libro",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.book),
                ),

                // Validación del campo
                validator: (value) =>
                    value!.isEmpty ? "Ingrese un título" : null,
              ),

              SizedBox(height: 16),

              // ---------- CAMPO AUTOR ----------
              TextFormField(
                controller: _authorController,
                decoration: InputDecoration(
                  labelText: "Autor",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Ingrese un autor" : null,
              ),

              SizedBox(height: 16),

              // ---------- CAMPO AÑO ----------
              TextFormField(
                controller: _yearController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Año de creación",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Ingrese el año";
                  }
                  if (int.tryParse(value) == null) {
                    return "Ingrese un año válido";
                  }
                  return null;
                },
              ),

              SizedBox(height: 16),

              // ---------- CAMPO DESCRIPCIÓN ----------
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: "Descripción",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                ),

                // Permite varias líneas de texto
                maxLines: 3,

                validator: (value) =>
                    value!.isEmpty ? "Ingrese una descripción" : null,
              ),

              SizedBox(height: 16),

              // ---------- CAMPO URL DE IMAGEN ----------
              TextFormField(
                controller: _photoUrlController,

                decoration: InputDecoration(
                  labelText: "URL de la foto (Portada)",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.image),
                  helperText: "Ingrese una URL válida de imagen",
                ),

                // Cada vez que se escribe se actualiza la pantalla
                onChanged: (value) => setState(() {}),

                validator: (value) =>
                    value!.isEmpty ? "Ingrese una URL" : null,
              ),

              SizedBox(height: 16),

              // ---------- PREVISUALIZACIÓN DE LA IMAGEN ----------
              if (_photoUrlController.text.isNotEmpty)
                Container(
                  height: 200,

                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),

                    // Carga la imagen desde internet
                    child: Image.network(
                      _photoUrlController.text,
                      fit: BoxFit.cover,

                      // Si falla la imagen
                      errorBuilder: (context, error, stackTrace) =>
                          Center(child: Text("Error al cargar imagen")),
                    ),
                  ),
                ),

              SizedBox(height: 24),

              // ---------- BOTÓN GUARDAR ----------
              ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),

                // Acción del botón
                onPressed: () async {

                  // Valida el formulario
                  if (_formKey.currentState!.validate()) {

                    // Se crea un objeto Book con los datos del formulario
                    final book = Book(
                      id: widget.book?.id,
                      title: _titleController.text,
                      author: _authorController.text,
                      description: _descriptionController.text,
                      photoUrl: _photoUrlController.text,
                      year: int.parse(_yearController.text),
                    );

                    // Guarda el libro usando el controlador
                    await controller.saveBook(book);

                    // Cierra la pantalla y regresa a la anterior
                    Navigator.pop(context);
                  }
                },

                // Texto del botón dependiendo si es nuevo o edición
                child: Text(
                    widget.book == null
                        ? "Agregar Libro"
                        : "Guardar Cambios"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}