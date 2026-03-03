import 'dart:io';

void main() {
  print('Welcom to ');
  var mylibrary = LibraryManager();
  var b1 = Book(
    author: 'mariam',
    isBorrowed: true,
    title: 'book23',
    pageNumber: 300,
    editionNumber: 'abcd123',
  );
  var b2 = Book(
    author: 'shenouda',
    isBorrowed: false,
    title: 'Dart 123',
    pageNumber: 150,
    editionNumber: 'nmb678',
  );
  mylibrary.addBook(b2);
  mylibrary.addBook(b1);

  mylibrary.printInventory();
  numbers();
  calculator();
  password();
  input();
  x();
  furuts();
}

// 1 جدول الضرب والمستخدم يختار الرقم
void numbers() {
  print("Enter a number to display its multiplication table");
  print(" please ,enter a number");
  int number = int.parse(stdin.readLineSync()!);
  for (int i = 1; i <= 12; i++) {
    print("${number} X ${i} = ${i * number}");
  }
  ;
  print('-------------------------');
}

// 2 اضيف عناصر لقائمة  واظهارها
void furuts() {
  print("Welcome! Displaying all entries greater display the current list .");
  List furuts = ['Appel', 'panana'];
  print(furuts);
  print('please ,enter list to furuts:');

  String furute = stdin.readLineSync()!;
  furuts.add(furute);
  for (var x in furuts) {
    print('-------------');
    print('$x');
  }
  print('--------------------');
}

// 3           بيظهر الارقام اعلى من 15
void x() {
  print('Welcome! Displaying all entries greater than 5');
  List<int> y = [2, 3, 4, 25, 30, 35, 50];
  for (var num in y) {
    if (num > 5) {
      print(num);
    }
    ;
    //break;
  }
  print('-------------------');
}

// 4  input number / 2
void input() {
  print("Enter the number to check if it's divisible by 2");
  print('pleas ,Enter a number(0 to Exit)');
  bool keep = true;
  for (int i = 1; i <= 2; i++) {
    stdout.write('Enter a number');
    String? input2 = stdin.readLineSync();
    double? number = double.tryParse(input2 ?? '');
    if (number! <= 0) {
      print('Exit ,thank you');
      keep:
      false;
    } else {
      double result = number / 2;
      print('result $number ÷ 2 : $result');
    }
    // break;
    print('----------------');
  }
  ;
}

// 5
void password() {
  String correctPassword = 'abc123';
  String userInput;
  print('---welcom the correct password');
  do {
    stdout.write('Enter your password : ');
    userInput = stdin.readLineSync()!.toLowerCase();
    if (userInput != correctPassword) {
      print('worning');
    }
  } while (userInput != correctPassword);
  print('Login sucessful!');
  print('---------------------');
}

// 6  تجيع رقمين المستخدم بيدخلهم
void calculator() {
  double sum = 0;
  int? i;
  print('--- Welcome to the Simple Calculator ---');
  print('Enter numbers to sum them up. Type "0" to finish and see the result.');
  for (int i = 1; i <= 2; i++) {
    stdout.write('Enter a number : ');
    String input = stdin.readLineSync()!;
    double number = double.tryParse(input) ?? 0;
    sum += number;
  }
  print("the total sum =${sum}");
}

class Book {
  String title;
  String author;
  bool isBorrowed = false;
  int pageNumber;
  var editionNumber;
  Book({
    required this.author,
    required this.isBorrowed,
    required this.title,
    required this.pageNumber,
    required this.editionNumber,
  });
}

class LibraryManager {
  List<Book> allBooks = [];

  void addBook(Book book) => allBooks.add(book);
  void printInventory() {
    print('--- Books List---- ');
    for (var book in allBooks) {
      print(
        'Title: ${book.title} | Author: ${book.author}  | isBorrowed : ${book.isBorrowed}',
      );
    }
  }
}
