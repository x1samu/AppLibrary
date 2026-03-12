// Importa la librería para trabajar con JSON (convertir datos a texto y viceversa)
import 'dart:convert';

// Importa SharedPreferences para guardar datos localmente en el dispositivo
import 'package:shared_preferences/shared_preferences.dart';

// Importa el modelo Book
import '../models/book.dart';

// Clase que maneja las operaciones de almacenamiento de libros
class BookService {

  // Clave que se usará para guardar los datos en SharedPreferences
  static const String _key = 'books_data';


  // ---------- MÉTODO PARA OBTENER TODOS LOS LIBROS ----------
  Future<List<Book>> getBooks() async {

    // Obtiene la instancia de SharedPreferences
    final prefs = await SharedPreferences.getInstance();

    // Obtiene el texto guardado con la clave books_data
    final String? booksJson = prefs.getString(_key);

    // Si no hay datos guardados retorna una lista vacía
    if (booksJson == null) return [];

    // Convierte el JSON guardado en una lista de datos
    List data = json.decode(booksJson);

    // Convierte cada elemento del JSON en un objeto Book
    return data.map((e) => Book.fromJson(e)).toList();
  }


  // ---------- MÉTODO PARA GUARDAR O ACTUALIZAR UN LIBRO ----------
  Future<void> saveBook(Book book) async {

    // Obtiene SharedPreferences
    final prefs = await SharedPreferences.getInstance();

    // Obtiene la lista actual de libros
    final List<Book> books = await getBooks();
    
    // Si el libro no tiene id significa que es un libro nuevo
    if (book.id == null) {

      // CREATE (crear libro)

      // Genera un ID único usando la fecha actual
      book.id = DateTime.now().millisecondsSinceEpoch;

      // Agrega el libro a la lista
      books.add(book);

    } else {

      // UPDATE (actualizar libro)

      // Busca la posición del libro con el mismo ID
      final index = books.indexWhere((element) => element.id == book.id);

      // Si encuentra el libro lo reemplaza
      if (index != -1) {
        books[index] = book;
      }
    }
    
    // Guarda nuevamente toda la lista convertida a JSON
    await prefs.setString(
      _key,
      json.encode(
        books.map((e) => e.toJson()).toList(),
      ),
    );
  }


  // ---------- MÉTODO PARA ELIMINAR UN LIBRO ----------
  Future<void> deleteBook(int id) async {

    // Obtiene SharedPreferences
    final prefs = await SharedPreferences.getInstance();

    // Obtiene la lista actual de libros
    final List<Book> books = await getBooks();

    // Elimina el libro cuyo ID coincida
    books.removeWhere((element) => element.id == id);

    // Guarda nuevamente la lista actualizada
    await prefs.setString(
      _key,
      json.encode(
        books.map((e) => e.toJson()).toList(),
      ),
    );
  }
}