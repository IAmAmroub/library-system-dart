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

class User {
  int id;
  String name;

  User(this.id, this.name);

  // Display user information.
  void displayInfo() {
    print('User ID: $id | Name: $name');
  }
}

class Library {
  List<Book> books = [];
  List<User> users = [];

  // Add a book to the library.
  void addBook(Book book) {
    books.add(book);
    print('Book added: ${book.title}');
  }

  // Add a user to the library.
  void addUser(User user) {
    users.add(user);
    print('User added: ${user.name}');
  }

  // Borrow a book using its ID.
  void borrowBook(int bookId) {
    for (Book book in books) {
      if (book.id == bookId) {
        if (book.borrowed) {
          print('Book is already borrowed.');
        } else {
          book.borrowed = true;
          print('Borrowed: ${book.title}');
        }
        return;
      }
    }

    print('Book not found.');
  }

  // Return a borrowed book.
  void returnBook(int bookId) {
    for (Book book in books) {
      if (book.id == bookId) {
        if (!book.borrowed) {
          print('Book is already available.');
        } else {
          book.borrowed = false;
          print('Returned: ${book.title}');
        }
        return;
      }
    }

    print('Book not found.');
  }

  // Display all library information.
  void displayInfo() {
    print('\n--- Books ---');

    for (Book book in books) {
      book.displayInfo();
    }

    print('\n--- Users ---');

    for (User user in users) {
      user.displayInfo();
    }
  }
}
