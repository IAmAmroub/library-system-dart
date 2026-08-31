class Book {
  int id;
  String title;
  bool borrowed;

  Book(this.id, this.title, {this.borrowed = false});

  // Display book information.
  void displayInfo() {
    print(
      'Book ID: $id | Title: $title | Status: ${borrowed ? 'Borrowed' : 'Available'}',
    );
  }
}
