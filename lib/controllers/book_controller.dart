import '../models/book.dart';
import '../services/book_service.dart';

class BookController {
  final _service = BookService();

  Future<List<Book>> listBooks() async {
    return await _service.getBooks();
  }

  Future<void> saveBook(Book book) async {
    await _service.saveBook(book);
  }

  Future<void> deleteBook(int id) async {
    await _service.deleteBook(id);
  }
}
