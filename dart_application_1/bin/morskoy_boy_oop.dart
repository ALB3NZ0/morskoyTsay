// Импорты для работы с консолью
import 'dart:io';
import '../lib/battleship/human_player.dart';
import '../lib/battleship/computer_player.dart';

// Главная функция программы
void main() {
  print('=== Игра Морской Бой ===');
  print('Привет! Это моя игра Морской Бой с использованием классов и наследования!');
  
  while (true) {
    // Создаем игроков (человек и компьютер)
    HumanPlayer player = HumanPlayer('Игрок');
    ComputerPlayer computer = ComputerPlayer('Компьютер');
    
    // Расставляем корабли
    print('\n=== Расстановка кораблей ===');
    int playerShips = player.placeShips();
    int computerShips = computer.placeShips();
    
    // Основной игровой цикл
    bool gameOver = false;
    String winner = '';
    
    while (!gameOver) {
      // Показываем доски
      print('\n' + '='*50);
      print('Ваша доска:');
      player.showBoard(true);
      print('\nДоска противника:');
      computer.showBoard(false);
      
      // Ход игрока
      bool hit = player.makeMove(computer);
      if (hit) {
        // Проверяем, потоплен ли корабль
        if (computer.sunkShips > 0) {
          print('Корабль потоплен! Потоплено кораблей: ${computer.sunkShips}');
        }
      }
      
      // Проверяем победу игрока
      if (computer.allShipsSunk()) {
        gameOver = true;
        winner = 'Вы';
        break;
      }
      
      // Ход компьютера
      bool compHit = computer.makeMove(player);
      if (compHit) {
        // Проверяем, потоплен ли корабль
        if (player.sunkShips > 0) {
          print('Ваш корабль потоплен! Потоплено ваших кораблей: ${player.sunkShips}');
        }
      }
      
      // Проверяем победу компьютера
      if (player.allShipsSunk()) {
        gameOver = true;
        winner = 'Компьютер';
        break;
      }
      
      // Показываем статистику
      print('\nСтатистика:');
      print('Ваши попадания: ${computer.hits} из $computerShips');
      print('Потоплено кораблей противника: ${computer.sunkShips}');
      print('Попадания компьютера: ${player.hits} из $playerShips');
      print('Потоплено ваших кораблей: ${player.sunkShips}');
    }
    
    // Показываем финальные доски
    print('\n' + '='*50);
    print('ИГРА ОКОНЧЕНА!');
    print('Победитель: $winner!');
    print('\nВаша доска:');
    player.showBoard(true);
    print('\nДоска противника:');
    computer.showBoard(true);
    print('\nФинальная статистика:');
    print('Ваши попадания: ${computer.hits} из $computerShips');
    print('Потоплено кораблей противника: ${computer.sunkShips}');
    print('Попадания компьютера: ${player.hits} из $playerShips');
    print('Потоплено ваших кораблей: ${player.sunkShips}');
    
    // Спрашиваем, хочет ли играть еще
    print('\nPlay again? (y/n)');
    String? answer = stdin.readLineSync()?.toLowerCase();
    if (answer != 'y' && answer != 'yes') {
      print('Thanks for playing! Goodbye!');
      break;
    }
    print('\n' + '='*50 + '\n');
  }
}

