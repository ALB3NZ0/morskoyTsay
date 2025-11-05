// Импорты
import 'dart:io';
import 'dart:math';
import 'ship.dart';

// Базовый класс для игрока
abstract class Player {
  String name; // Имя игрока
  List<List<String>> board; // Доска для отображения
  List<List<bool>> shipBoard; // Доска с кораблями
  List<Ship> ships; // Список кораблей
  int hits; // Количество попаданий
  int sunkShips; // Количество потопленных кораблей
  
  // Размер доски
  static const int BOARD_SIZE = 10;
  
  // Символы для отображения
  static const String EMPTY = '~';
  static const String SHIP = 'O';
  static const String MISS = '•';
  static const String HIT = 'X';
  static const String SUNK = '#';
  
  // Конструктор
  Player(this.name) 
      : board = List.generate(BOARD_SIZE, (_) => List.filled(BOARD_SIZE, EMPTY)),
        shipBoard = List.generate(BOARD_SIZE, (_) => List.filled(BOARD_SIZE, false)),
        ships = [],
        hits = 0,
        sunkShips = 0;
  
  // Абстрактный метод для размещения кораблей (каждый класс реализует по-своему)
  int placeShips();
  
  // Абстрактный метод для хода (каждый класс реализует по-своему)
  bool makeMove(Player opponent);
  
  // Метод для проверки попадания
  bool checkHit(int row, int col) {
    if (shipBoard[row][col]) {
      // Находим корабль, в который попали
      for (var ship in ships) {
        for (var cell in ship.cells) {
          if (cell[0] == row && cell[1] == col) {
            ship.addHit();
      board[row][col] = Player.HIT;
      hits++;
      
      // Проверяем, потоплен ли корабль
      if (ship.checkIfSunk()) {
        markShipAsSunk(ship);
        sunkShips++;
        return true; // Возвращаем true, если корабль потоплен
      }
      return true; // Попадание, но корабль еще не потоплен
          }
        }
      }
      return true;
    } else {
      board[row][col] = Player.MISS;
      return false; // Промах
    }
  }
  
  // Метод для пометки корабля как потопленного
  void markShipAsSunk(Ship ship) {
    // Помечаем все клетки корабля как потопленные
    for (var cell in ship.cells) {
      int r = cell[0];
      int c = cell[1];
      board[r][c] = Player.SUNK;
    }
    
    // Помечаем соседние клетки как промахи
    List<List<int>> neighbors = ship.getNeighboringCells(Player.BOARD_SIZE);
    for (var neighbor in neighbors) {
      int r = neighbor[0];
      int c = neighbor[1];
      if (board[r][c] == Player.EMPTY || board[r][c] == Player.SHIP) {
        board[r][c] = Player.MISS;
      }
    }
  }
  
  // Метод для обновления доски отображения
  void updateDisplayBoard() {
    for (int i = 0; i < Player.BOARD_SIZE; i++) {
      for (int j = 0; j < Player.BOARD_SIZE; j++) {
        if (shipBoard[i][j] && (board[i][j] == Player.EMPTY || board[i][j] == Player.SHIP)) {
          board[i][j] = Player.SHIP;
        }
      }
    }
  }
  
  // Метод для показа доски
  void showBoard(bool showShips) {
    // Показываем номера столбцов
    String header = '   ';
    for (int j = 1; j <= Player.BOARD_SIZE; j++) {
      header += '${j.toString().padLeft(2)} ';
    }
    print(header);
    
    // Показываем строки доски
    for (int i = 0; i < Player.BOARD_SIZE; i++) {
      String row = '${(i+1).toString().padLeft(2)} ';
      for (int j = 0; j < Player.BOARD_SIZE; j++) {
        String cell = board[i][j];
        // Если это доска противника и не показываем корабли, скрываем их
        if (!showShips && cell == Player.SHIP) {
          cell = Player.EMPTY;
        }
        row += '$cell  ';
      }
      print(row);
    }
  }
  
  // Метод для проверки, все ли корабли потоплены
  bool allShipsSunk() {
    int totalCells = 0;
    for (var ship in ships) {
      totalCells += ship.size;
    }
    return hits >= totalCells;
  }
}

