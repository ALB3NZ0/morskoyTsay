import 'dart:io';

void main() {
  stdout.write('Введите число: ');
  String? input = stdin.readLineSync();

  // Проверка на пустую строку или null
  if (input == null || input.isEmpty) {
    print('Неправильное значение');
    return;
  }

  // Попытка преобразовать строку в число
  int? n = int.tryParse(input);

  // Проверка, что ввод корректный и в допустимом диапазоне
  if (n == null || n <= 0 || n > 50) {
    print('Неправильное значение');
    return;
  }

  // Вывод чисел от 0 до n
  for (int i = 0; i <= n; i++) {
    print(i);
  }

  // Вывод чисел с текстом "привет"
  for (int i = 0; i <= n; i++) {
    print('$iпривет');
  }
}
