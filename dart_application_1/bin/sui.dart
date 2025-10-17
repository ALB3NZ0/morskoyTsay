import 'dart:io';

void main() {
  // Ввод первого числа
  stdout.write('Введите первое число: ');
  int a = int.parse(stdin.readLineSync()!);

  // Ввод второго числа
  stdout.write('Введите второе число: ');
  int b = int.parse(stdin.readLineSync()!);

  // Вычисляем следующие два числа
  int c = a + b;
  int d = b + c;

  // Выводим результат
  print(c);
  print(d);
}
