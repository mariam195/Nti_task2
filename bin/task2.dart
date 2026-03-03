import 'dart:io';

void main() {
  calculator();
  password();
  input();
  x();
  furuts();
  numbers();
}

// 1 جدول الضرب والمستخدم يختار الرقم
void numbers() {
  print(" please ,enter a number");
  int number = int.parse(stdin.readLineSync()!);
  for (int i = 1; i <= 12; i++) {
    print("${number} X ${1} = ${i * number}");
  }
  ;
  print('-------------------------');
}

// 2 اضيف عناصر لقائمة  واظهارها
void furuts() {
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

// 3 بيظهر الارقام اعلى من 15
void x() {
  List<int> y = [2, 3, 4, 25, 30, 35, 50];
  for (var num in y) {
    if (num > 5) {
      print(num);
    }
    ;
    break;
  }
  print('-------------------');
}

// 4  input number / 2
void input() {
  print('pleas ,Enter a number(0 to Exit)');
  bool keepRunning = true;
  while (keepRunning) {
    stdout.write('Enter a number');
    String? input2 = stdin.readLineSync();
    double? number = double.tryParse(input2 ?? '');
    if (number! <= 0) {
      print('Exit ,thank you');
      keepRunning = false;
    } else {
      double result = number / 2;
      print('result $number ÷ 2 : $result');
    }
    break;
    print('----------------');
  }
}

// 5
void password() {
  String correctPassword = 'abc123';
  String userInput;
  print('Hello');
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
    stdout.write('Enter a  two number : ');
    String input = stdin.readLineSync()!;
    double number = double.tryParse(input ?? '0') ?? 0;
    sum += number;
  }
  print("the total sum =${sum}");
}
