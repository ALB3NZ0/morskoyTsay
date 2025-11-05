// Импорты
import 'dart:io';
import 'dart:math';
import 'player.dart';
import 'ship.dart';

// Класс для игрока-человека (наследуется от Player)
class HumanPlayer extends Player {
  HumanPlayer(String name) : super(name);
  
  // Метод для размещения кораблей человеком
  @override
  int placeShips() {
    print('\n=== Ручная расстановка кораблей ===');
    print('Выберите режим:');
    print('1 - Автоматическая расстановка');
    print('2 - Ручная расстановка');
    int mode = getSetupMode();
    
    if (mode == 1) {
      return autoPlaceShips();
    } else {
      return manualPlaceShips();
    }
  }
  
  // Метод для получения режима расстановки
  int getSetupMode() {
    while (true) {
      print('Введите 1 или 2:');
      String? input = stdin.readLineSync();
      int? mode = int.tryParse(input ?? '');
      if (mode == 1 || mode == 2) return mode!;
      print('Неправильный выбор! Введите 1 или 2');
    }
  }
  
  // Автоматическая расстановка кораблей
  int autoPlaceShips() {
    print('\nРасставляю ваши корабли автоматически...');
    int shipCount = 0;
    List<int> shipSizes = [4, 3, 3, 2, 2, 2, 1, 1, 1, 1];
    
    for (int size in shipSizes) {
      bool placed = false;
      int attempts = 0;
      int maxAttempts = 500;
      
      Random rnd = Random();
      while (!placed && attempts < maxAttempts) {
        int row = rnd.nextInt(Player.BOARD_SIZE);
        int col = rnd.nextInt(Player.BOARD_SIZE);
        bool horizontal = rnd.nextBool();
        
        if (canPlaceShip(size, row, col, horizontal)) {
          placeShip(size, row, col, horizontal);
          shipCount += size;
          placed = true;
        }
        attempts++;
      }
    }
    
    updateDisplayBoard();
    print('Корабли расставлены!');
    return shipCount;
  }
  
  // Ручная расстановка кораблей
  int manualPlaceShips() {
    int shipCount = 0;
    List<int> shipSizes = [4, 3, 3, 2, 2, 2, 1, 1, 1, 1];
    
    for (int size in shipSizes) {
      while (true) {
        showBoard(true);
        print('\nРазместите корабль размером $size');
        print('Введите координаты (строка столбец) и направление (h-горизонтально, v-вертикально):');
        print('Например: 1 2 h');
        
        String? input = stdin.readLineSync();
        if (input == null) continue;
        
        List<String> parts = input.trim().split(' ');
        if (parts.length != 3) {
          print('Нужно три значения: строка столбец направление');
          continue;
        }
        
        int? row = int.tryParse(parts[0]);
        int? col = int.tryParse(parts[1]);
        String direction = parts[2].toLowerCase();
        
        if (row == null || col == null) {
          print('Введите числа!');
          continue;
        }
        
        row--; col--;
        
        if (row < 0 || row >= Player.BOARD_SIZE || col < 0 || col >= Player.BOARD_SIZE) {
          print('Координаты вне диапазона!');
          continue;
        }
        
        bool horizontal = (direction == 'h' || direction == 'горизонтально');
        
        if (!canPlaceShip(size, row, col, horizontal)) {
          print('Невозможно разместить корабль здесь! Попробуйте другое место.');
          continue;
        }
        
        placeShip(size, row, col, horizontal);
        shipCount += size;
        break;
      }
    }
    
    updateDisplayBoard();
    return shipCount;
  }
  
  // Метод для проверки, можно ли разместить корабль
  bool canPlaceShip(int size, int row, int col, bool horizontal) {
    if (horizontal) {
      if (col + size > Player.BOARD_SIZE) return false;
    } else {
      if (row + size > Player.BOARD_SIZE) return false;
    }
    
    List<List<int>> cellsToCheck = [];
    
    if (horizontal) {
      for (int c = col; c < col + size; c++) {
        cellsToCheck.add([row, c]);
        for (int dr = -1; dr <= 1; dr++) {
          for (int dc = -1; dc <= 1; dc++) {
            int nr = row + dr;
            int nc = c + dc;
            if (nr >= 0 && nr < Player.BOARD_SIZE && nc >= 0 && nc < Player.BOARD_SIZE) {
              bool alreadyAdded = false;
              for (var cell in cellsToCheck) {
                if (cell[0] == nr && cell[1] == nc) {
                  alreadyAdded = true;
                  break;
                }
              }
              if (!alreadyAdded) {
                cellsToCheck.add([nr, nc]);
              }
            }
          }
        }
      }
    } else {
      for (int r = row; r < row + size; r++) {
        cellsToCheck.add([r, col]);
        for (int dr = -1; dr <= 1; dr++) {
          for (int dc = -1; dc <= 1; dc++) {
            int nr = r + dr;
            int nc = col + dc;
            if (nr >= 0 && nr < Player.BOARD_SIZE && nc >= 0 && nc < Player.BOARD_SIZE) {
              bool alreadyAdded = false;
              for (var cell in cellsToCheck) {
                if (cell[0] == nr && cell[1] == nc) {
                  alreadyAdded = true;
                  break;
                }
              }
              if (!alreadyAdded) {
                cellsToCheck.add([r, nc]);
              }
            }
          }
        }
      }
    }
    
    for (var cell in cellsToCheck) {
      int r = cell[0];
      int c = cell[1];
      if (shipBoard[r][c]) return false;
    }
    
    return true;
  }
  
  // Метод для размещения корабля
  void placeShip(int size, int row, int col, bool horizontal) {
    Ship ship = Ship(size: size, isHorizontal: horizontal);
    
    if (horizontal) {
      for (int c = col; c < col + size; c++) {
        shipBoard[row][c] = true;
        ship.cells.add([row, c]);
      }
    } else {
      for (int r = row; r < row + size; r++) {
        shipBoard[r][col] = true;
        ship.cells.add([r, col]);
      }
    }
    
    ships.add(ship);
  }
  
  // Метод для хода человека
  @override
  bool makeMove(Player opponent) {
    while (true) {
      print('\n=== Ваш ход ===');
      print('Введите координаты для выстрела (строка столбец):');
      String? input = stdin.readLineSync();
      
      if (input == null) {
        print('Введите координаты!');
        continue;
      }
      
      List<String> parts = input.trim().split(' ');
      if (parts.length != 2) {
        print('Нужно два числа! Например: 1 2');
        continue;
      }
      
      int? row = int.tryParse(parts[0]);
      int? col = int.tryParse(parts[1]);
      
      if (row == null || col == null) {
        print('Введите числа!');
        continue;
      }
      
      row--; col--;
      
      if (row < 0 || row >= Player.BOARD_SIZE || col < 0 || col >= Player.BOARD_SIZE) {
        print('Координаты вне диапазона!');
        continue;
      }
      
      // Проверяем, не стреляли ли уже сюда
      if (opponent.board[row][col] == Player.MISS || 
          opponent.board[row][col] == Player.HIT || 
          opponent.board[row][col] == Player.SUNK) {
        print('Вы уже стреляли сюда!');
        continue;
      }
      
      // Делаем выстрел
      bool hit = opponent.checkHit(row, col);
      if (hit) {
        print('ПОПАДАНИЕ!');
        // Проверяем, потоплен ли корабль (уже проверяется в checkHit)
        return true;
      } else {
        print('Промах!');
        return false;
      }
    }
  }
}


