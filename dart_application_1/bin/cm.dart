import 'dart:io';

void main() {
  stdout.write('Введите количество сантиметров: ');
  String? input = stdin.readLineSync();

  // Проверка на пустую строку, буквы или ноль
  if (input == null || input.isEmpty || double.tryParse(input) == null || double.parse(input) == 0) {
    print('Неправильное значение');
    return;
  }

  double cm = double.parse(input);
  double meters = cm / 100;

  print('$meters метр${meters == 1 ? "" : ""}');
}