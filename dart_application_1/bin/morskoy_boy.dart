// Импорты для работы с консолью
import 'dart:io';
import '../lib/battleship/human_player.dart';
import '../lib/battleship/computer_player.dart';

// Главная функция программы
void main() {
  print('=== Игра Морской Бой ===');
  print('Привет! Это моя игра Морской Бой с использованием классов и наследования!');
  
  while (true) {
    // Создаем игроков (человек и компьютер) через наследование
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
      // Показываем доски перед началом ходов
      print('\n' + '='*50);
      print('Ваша доска:');
      player.showBoard(true);
      print('\nДоска противника:');
      computer.showBoard(false);
      
      // Ход игрока - продолжаем пока попадает
      bool playerHit = true;
      while (playerHit && !gameOver) {
        // Сохраняем количество потопленных кораблей до хода
        int sunkBefore = computer.sunkShips;
        
        bool hit = player.makeMove(computer);
        
        // Показываем доски после каждого хода
        print('\n' + '-'*50);
        print('Ваша доска:');
        player.showBoard(true);
        print('\nДоска противника:');
        computer.showBoard(false);
        
        // Проверяем победу игрока после каждого хода
        if (computer.allShipsSunk()) {
          gameOver = true;
          winner = 'Вы';
          break;
        }
        
        if (hit) {
          // Проверяем, потоплен ли корабль в этом ходе
          if (computer.sunkShips > sunkBefore) {
            print('Корабль потоплен! Потоплено кораблей: ${computer.sunkShips}');
          }
          print('Продолжаете ход!');
          playerHit = true; // Продолжаем ходить
        } else {
          print('Промах! Ход переходит к противнику.');
          playerHit = false; // Переходим к компьютеру
        }
      }
      
      if (gameOver) break;
      
      // Ход компьютера - продолжаем пока попадает
      bool computerHit = true;
      while (computerHit && !gameOver) {
        // Сохраняем количество потопленных кораблей до хода
        int sunkBefore = player.sunkShips;
        
        bool compHit = computer.makeMove(player);
        
        // Показываем доски после каждого хода
        print('\n' + '-'*50);
        print('Ваша доска:');
        player.showBoard(true);
        print('\nДоска противника:');
        computer.showBoard(false);
        
        // Проверяем победу компьютера после каждого хода
        if (player.allShipsSunk()) {
          gameOver = true;
          winner = 'Компьютер';
          break;
        }
        
        if (compHit) {
          // Проверяем, потоплен ли корабль в этом ходе
          if (player.sunkShips > sunkBefore) {
            print('Ваш корабль потоплен! Потоплено ваших кораблей: ${player.sunkShips}');
          }
          print('Компьютер продолжает ход!');
          computerHit = true; // Продолжаем ходить
        } else {
          print('Компьютер промахнулся! Ход переходит к вам.');
          computerHit = false; // Переходим к игроку
        }
      }
      
      if (gameOver) break;
      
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
