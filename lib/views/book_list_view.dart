// Importa los componentes visuales de Flutter
import 'package:flutter/material.dart';

// Importa el controlador que maneja las operaciones con libros (listar, guardar, eliminar)
import '../controllers/book_controller.dart';

// Importa el modelo Book
import '../models/book.dart';

// Importa la vista del formulario para agregar o editar libros
import 'book_form_view.dart';

// Importa la vista para ver el detalle del libro
import 'book_detail_view.dart';


// Pantalla principal donde se muestra la lista de libros
// StatefulWidget porque el contenido puede cambiar (agregar, eliminar, buscar)
class BookListView extends StatefulWidget {
  @override
  State<BookListView> createState() => _BookListViewState();
}


// Clase que controla el estado de la pantalla
class _BookListViewState extends State<BookListView> {

  // Controlador para manejar operaciones de libros
  final controller = BookController();

  // Future que traerá la lista de libros desde la base de datos
  late Future<List<Book>> booksFuture;
  
  // ---------- VARIABLES PARA EL BUSCADOR ----------
  
  // Controlador del campo de búsqueda
  final TextEditingController _searchController = TextEditingController();

  // Indica si el modo búsqueda está activo
  bool _isSearching = false;

  // Lista completa de libros
  List<Book> _allBooks = [];

  // Lista filtrada cuando se usa el buscador
  List<Book> _filteredBooks = [];


  // Método que se ejecuta cuando inicia la pantalla
  @override
  void initState() {
    super.initState();

    // Carga los libros
    _refreshBooks();
  }


  // Método para actualizar la lista de libros
  void _refreshBooks() {

    setState(() {

      // Llama al controlador para obtener todos los libros
      booksFuture = controller.listBooks();
    });

    // Cuando el Future termine se guardan los datos en listas locales
    booksFuture.then((value) {
      setState(() {
        _allBooks = value;
        _filteredBooks = value;
      });
    });
  }


  // Método que filtra los libros según el texto buscado
  void _filterBooks(String query) {

    setState(() {

      // Filtra por título o autor
      _filteredBooks = _allBooks
          .where((book) =>
              book.title.toLowerCase().contains(query.toLowerCase()) ||
              book.author.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }


  // Construye toda la interfaz gráfica
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // ---------- BARRA SUPERIOR ----------
      appBar: AppBar(

        centerTitle: true,

        // Si se está buscando se muestra el campo de búsqueda
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                style: TextStyle(color: Colors.white),

                decoration: InputDecoration(
                  hintText: "Buscar libro o autor...",
                  hintStyle: TextStyle(color: Colors.white70),
                  border: InputBorder.none,
                ),

                // Cada vez que se escribe se filtran los libros
                onChanged: _filterBooks,
              )

            // Si no está buscando se muestra el título
            : Text(
                "BIBLIOTECA SAS",
                style: TextStyle(
                  fontFamily: 'Georgia',
                  letterSpacing: 2.0,

                  // Sombra al texto
                  shadows: [
                    Shadow(
                      blurRadius: 2.0,
                      color: Colors.black26,
                      offset: Offset(1.0, 1.0),
                    ),
                  ],
                ),
              ),

        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 4,
        foregroundColor: Colors.white,


        // ---------- BOTÓN DE BÚSQUEDA ----------
        actions: [

          IconButton(

            // Cambia el icono dependiendo si se está buscando
            icon: Icon(_isSearching ? Icons.close : Icons.search),

            onPressed: () {

              setState(() {

                if (_isSearching) {

                  // Si estaba buscando se cierra el buscador
                  _isSearching = false;
                  _searchController.clear();
                  _filteredBooks = _allBooks;

                } else {

                  // Activa el buscador
                  _isSearching = true;
                }
              });
            },
          ),
        ],
      ),


      // ---------- BOTÓN PARA AGREGAR LIBROS ----------
      floatingActionButton: FloatingActionButton(

        backgroundColor: Theme.of(context).colorScheme.secondary,

        child: Icon(Icons.add, color: Colors.white),

        onPressed: () async {

          // Abre la pantalla del formulario
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => BookFormView()),
          );

          // Actualiza la lista cuando vuelve
          _refreshBooks();
        },
      ),


      // ---------- CUERPO DE LA PANTALLA ----------
      body: FutureBuilder<List<Book>>(

        // Espera los datos del Future
        future: booksFuture,

        builder: (context, snapshot) {

          // Mientras carga muestra un indicador
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          // Si no hay datos muestra mensaje
          if (!snapshot.hasData || _allBooks.isEmpty) {

            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Icon(Icons.library_books, size: 64, color: Colors.grey),

                  SizedBox(height: 16),

                  Text(
                    "No hay libros en tu biblioteca",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }


          // Determina qué lista mostrar
          final booksToShow = _isSearching ? _filteredBooks : snapshot.data!;


          // Si no hay resultados en búsqueda
          if (booksToShow.isEmpty && _isSearching) {

            return Center(
              child: Text(
                "No se encontraron resultados",
                style: TextStyle(color: Colors.grey),
              ),
            );
          }


          // ---------- GRID DE LIBROS ----------
          return GridView.builder(

            padding: EdgeInsets.all(12),

            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(

              crossAxisCount: 2, // 2 columnas

              childAspectRatio: 0.7,

              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),

            itemCount: booksToShow.length,

            itemBuilder: (context, index) {

              final book = booksToShow[index];


              return InkWell(

                // Al tocar abre el detalle del libro
                onTap: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookDetailView(book: book),
                    ),
                  );
                },


                // ---------- TARJETA DEL LIBRO ----------
                child: Card(

                  elevation: 4,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,

                    children: [

                      // ---------- IMAGEN ----------
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),

                          child: book.photoUrl.isNotEmpty
                              ? Image.network(
                                  book.photoUrl,
                                  fit: BoxFit.cover,

                                  // Si la imagen falla
                                  errorBuilder: (context, error, stackTrace) =>
                                      Container(
                                        color: Colors.grey[300],
                                        child: Icon(Icons.book, size: 50, color: Colors.grey[600]),
                                      ),
                                )

                              : Container(
                                  color: Colors.grey[300],
                                  child: Icon(Icons.book, size: 50, color: Colors.grey[600]),
                                ),
                        ),
                      ),


                      // ---------- INFORMACIÓN ----------
                      Padding(
                        padding: const EdgeInsets.all(8.0),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [

                            // Título
                            Text(
                              book.title,
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),

                            // Autor y Año
                            Text(
                              "${book.author} (${book.year})",
                              style: TextStyle(color: Colors.grey[600], fontSize: 14),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),


                            // ---------- BOTONES ----------
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,

                              children: [

                                // BOTÓN EDITAR
                                IconButton(
                                  icon: Icon(Icons.edit, size: 20, color: Colors.blue),

                                  onPressed: () async {

                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => BookFormView(book: book),
                                      ),
                                    );

                                    _refreshBooks();
                                  },
                                ),


                                // BOTÓN ELIMINAR
                                IconButton(
                                  icon: Icon(Icons.delete, size: 20, color: Colors.red),

                                  onPressed: () async {

                                    // Confirmación antes de eliminar
                                    final confirm = await showDialog<bool>(
                                      context: context,

                                      builder: (context) => AlertDialog(
                                        title: Text("Eliminar Libro"),
                                        content: Text("¿Estás seguro de que quieres eliminar este libro?"),

                                        actions: [

                                          TextButton(
                                            onPressed: () => Navigator.pop(context, false),
                                            child: Text("Cancelar"),
                                          ),

                                          TextButton(
                                            onPressed: () => Navigator.pop(context, true),
                                            child: Text("Eliminar", style: TextStyle(color: Colors.red)),
                                          ),
                                        ],
                                      ),
                                    );

                                    // Si confirma se elimina
                                    if (confirm == true) {
                                      await controller.deleteBook(book.id!);
                                      _refreshBooks();
                                    }
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}