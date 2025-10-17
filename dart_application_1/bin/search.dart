import 'dart:io';

void main() {
  const List<String> names = [
    'Yura', 'Dima', 'Vika', 'Masha', 'Vova', 'Nikita', 'Vlad', 'Petya',
    'Kolya', 'Vasya', 'Sveta', 'Oleg', 'Alex', 'Alexey', 'Sergey',
    'Pavel', 'Ivan', 'Igor', 'Vladimir', 'Alexandr', 'Andrey', 'Egor', 'Maksim',
  ];

  stdout.write('Введите букву для поиска: ');
  String? input = stdin.readLineSync();

  // Проверка на пустую строку или число
  if (input == null || input.isEmpty || input.length != 1 || int.tryParse(input) != null) {
    print('Неправильное значение');
    return;
  }

  String letter = input.toLowerCase();

  // Поиск пользователей, содержащих букву (без учёта регистра)
  List<String> found = names.where((name) => name.toLowerCase().contains(letter)).toList();

  if (found.isEmpty) {
    print('Пользователи не найдены');
  } else {
    print('Найденные пользователи:');
    for (var user in found) {
      print(user);
    }
  }
}