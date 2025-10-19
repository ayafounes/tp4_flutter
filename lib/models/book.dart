class Book {
  String id;
  String title;
  String authors;
  String thumbnail;
  String description;

  Book(this.id, this.title, this.authors, this.thumbnail, this.description);

  factory Book.fromJson(Map parsedJson) {
    final String id = parsedJson['id'] ?? '';
    final String title = parsedJson['volumeInfo']?['title'] ?? '';

    String image = '';
    if (parsedJson['volumeInfo']?['imageLinks'] != null) {
      image = parsedJson['volumeInfo']['imageLinks']['thumbnail'] ?? '';
      if (image.isNotEmpty) {
        image = image.replaceAll('http://', 'https://');
      }
    }

    final String authors = (parsedJson['volumeInfo']?['authors'] == null)
        ? ''
        : parsedJson['volumeInfo']['authors'].toString();

    final String description = parsedJson['volumeInfo']?['description'] ?? '';

    return Book(id, title, authors, image, description);
  }
}