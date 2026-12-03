import 'dart:io';

void main() {
  print('First Num');
  String? input1 = stdin.readLineSync();
  double? num1 = double.tryParse(input1 ?? '');

  print('oprator');
  String? oprator = stdin.readLineSync()?.trim();

  print('second Num');
  String? input2 = stdin.readLineSync();
  double? num2 = double.tryParse(input2 ?? '');

  if (num1 == null || num2 == null) {
    print('are you kidding me ?!');
    return;
  }

  double result;
  switch (oprator) {
    case '+':
      result = num1 + num2;
      break;
    case '-':
      result = num1 - num2;
      break;
    case '*':
      result = num1 * num2;
      break;
    case '/':
      if (num2 == 0) {
        print('cant ya ahbal');
        return;
      }
      result = num1 / num2;

      break;
    default:
      print('error');
      return;
  }
  if (result % 1 == 0) {
    print(result.toInt());
  } else {
    print(result);
  }
}
