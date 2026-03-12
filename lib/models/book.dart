class Book {
  int? id;
  String title;
  String author;
  String description;
  String photoUrl;
  int year;

  Book({
    this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.photoUrl,
    required this.year,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'],
      title: json['title'],
      author: json['author'],
      description: json['description'],
      photoUrl: json['photoUrl'],
      year: json['year'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "author": author,
      "description": description,
      "photoUrl": photoUrl,
      "year": year,
    };
  }
}
