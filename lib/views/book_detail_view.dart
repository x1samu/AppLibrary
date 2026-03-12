// Importa la librería de Flutter que contiene los componentes visuales
import 'package:flutter/material.dart';

// Importa el modelo Book donde están los datos del libro
import '../models/book.dart';

// Se crea una clase llamada BookDetailView
// StatelessWidget significa que esta pantalla solo muestra información y no cambia su estado
class BookDetailView extends StatelessWidget {

  // Variable que almacenará la información del libro
  final Book book;

  // Constructor que recibe obligatoriamente un libro
  BookDetailView({required this.book});

  // Método que construye toda la interfaz visual de la pantalla
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Barra superior de la pantalla
      appBar: AppBar(

        // Título de la barra (el título del libro)
        title: Text(
          book.title,
          style: TextStyle(
            fontWeight: FontWeight.w900, // Texto más grueso
            letterSpacing: 1.2, // Espacio entre letras
          ),
        ),

        // Color de fondo de la barra
        backgroundColor: Theme.of(context).colorScheme.primary,

        elevation: 4, // Sombra de la barra
        foregroundColor: Colors.white, // Color del texto e íconos
      ),

      // Cuerpo de la pantalla
      body: SingleChildScrollView(

        // Permite hacer scroll si el contenido es grande
        child: Column(

          // Estira los elementos a lo ancho de la pantalla
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [

            // ---------- IMAGEN DE PORTADA ----------
            Container(
              height: 400, // Altura de la imagen

              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26, // Color de sombra
                    blurRadius: 10, // Difuminado de sombra
                    offset: Offset(0, 5), // Posición de la sombra
                  ),
                ],
              ),

              // Si la URL de la imagen NO está vacía
              child: book.photoUrl.isNotEmpty
                  ? Image.network(

                      // Carga imagen desde internet
                      book.photoUrl,

                      fit: BoxFit.cover, // Ajusta la imagen al contenedor

                      // Si ocurre un error cargando la imagen
                      errorBuilder: (context, error, stackTrace) =>
                          Container(
                            color: Colors.grey[300],
                            child: Icon(
                              Icons.book,
                              size: 100,
                              color: Colors.grey[600],
                            ),
                          ),
                    )

                  // Si el libro no tiene imagen
                  : Container(
                      color: Colors.grey[300],
                      child: Icon(
                        Icons.book,
                        size: 100,
                        color: Colors.grey[600],
                      ),
                    ),
            ),

            // ---------- INFORMACIÓN DEL LIBRO ----------
            Padding(
              padding: const EdgeInsets.all(20.0), // Espacio alrededor del contenido

              child: Column(

                // Alinea los elementos a la izquierda
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  // ---------- TÍTULO DEL LIBRO ----------
                  Text(
                    book.title,
                    style: TextStyle(
                      fontSize: 28, // Tamaño de letra
                      fontWeight: FontWeight.bold, // Negrita
                      color: Colors.purple[800], // Color morado
                    ),
                  ),

                  // Espacio entre elementos
                  SizedBox(height: 8),

                  // ---------- AUTOR DEL LIBRO ----------
                  Text(
                    "por ${book.author}", // Inserta el nombre del autor
                    style: TextStyle(
                      fontSize: 20,
                      fontStyle: FontStyle.italic, // Texto en cursiva
                      color: Colors.pink[400], // Color rosado
                    ),
                  ),

                  SizedBox(height: 4),

                  // ---------- AÑO DEL LIBRO ----------
                  Text(
                    "Publicado en: ${book.year}", // Muestra el año
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700],
                    ),
                  ),

                  // Línea divisora
                  Divider(height: 40, thickness: 1.5),

                  // ---------- TÍTULO DE SECCIÓN ----------
                  Text(
                    "Descripción",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple[600],
                    ),
                  ),

                  SizedBox(height: 12),

                  // ---------- DESCRIPCIÓN DEL LIBRO ----------
                  Text(
                    book.description,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5, // Espacio entre líneas
                      color: Colors.grey[800],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}