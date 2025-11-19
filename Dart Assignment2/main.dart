// Base class Book  
class Book {  
  String title;        // Title of the book  
  String author;       // Author of the book  
  double price;        // Price of the book  
  bool isAvailable;    // Availability of the book  

  // Constructor  
  Book(this.title, this.author, this.price, {this.isAvailable = true});  

  // Method to display book info  
  void displayInfo() {  
    print("Title: $title");  
    print("Author: $author");  
    print("Price: \$${price.toStringAsFixed(2)}");  
    print("Available: ${isAvailable ? 'Yes' : 'No'}");  
  }  

  // Function to borrow the book  
  void borrowBook() {  
    if (isAvailable) {  
      isAvailable = false;  
      print("Book borrowed successfully!");  
    } else {  
      print("Sorry, '$title' is currently not available.");  
    }  
  }  

  // Function to return the book  
  void returnBook() {  
    if (!isAvailable) {  
      isAvailable = true;  
      print("Book returned successfully!");  
    } else {  
      print("Book '$title' is already available.");  
    }  
  }  
}  

// Derived class EBook that extends Book  
class EBook extends Book {  
  double fileSize;  // Size of the eBook in MB  

  // Constructor  
  EBook(String title, String author, double price, this.fileSize, {bool isAvailable = true})  
      : super(title, author, price, isAvailable: isAvailable);  

  // Override displayInfo to include file size  
  @override  
  void displayInfo() {  
    super.displayInfo(); // Call the method from the parent class  
    print("File Size: ${fileSize.toStringAsFixed(2)} MB");  
  }  
}  

// Class Library  
class Library {  
  List<Book> books; // List of Book objects  

  // Constructor  
  Library() : books = [];  

  // Function to add a book to the library  
  void addBook(Book book) {  
    books.add(book);  
    print("Added '${book.title}' to the library.");  
  }  

  // Function to display available books  
  void displayAvailableBooks() {  
    print("Available books in the library:");  
    for (var book in books) {  
      if (book.isAvailable) {  
        book.displayInfo();  
        print(""); // Spacing for readability  
      }  
    }  
  }  
}  

void main() {  
  // Create a library instance  
  Library library = Library();  

  // Create book instances  
  Book book1 = Book("Secret", "Rhonda Byrne", 14.99);  
  Book book2 = Book("Magic", "Rhonda Byrne", 12.99);  
  Book book3 = Book("Power", "Rhonda Byrne", 10.99, isAvailable: false);  
  
  // Create eBook instances  
  EBook ebook1 = EBook("The Great Gatsby", "F. Scott Fitzgerald", 18.99, 1.5);  
  EBook ebook2 = EBook("Atomic Habits", "James Clear", 16.99, 2.0);  

  // Add books and eBooks to the library  
  library.addBook(book1);  
  library.addBook(book2);  
  library.addBook(book3);  
  library.addBook(ebook1);  
  library.addBook(ebook2);  

  // Display the list of available books  
  library.displayAvailableBooks();  

  // Simulate borrowing a book  
  print("Attempting to borrow 'Atomic Habits':");  
  ebook2.borrowBook(); // Should succeed  

  // Display available books again  
  print("\nAvailable books after borrowing 'Atomic Habits':");  
  library.displayAvailableBooks(); // Should not show 'Atomic Habits'  

  // Return the borrowed book  
  ebook2.returnBook(); // Should succeed  

  // Display available books again after returning  
  print("\nAvailable books after returning 'Atomic Habits':");  
  library.displayAvailableBooks(); // Should show 'Atomic Habits' again  
}