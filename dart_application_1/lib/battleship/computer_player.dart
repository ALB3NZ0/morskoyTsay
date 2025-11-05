// Импорты
import 'dart:math';
import 'player.dart';
import 'ship.dart';

// Класс для игрока-компьютера (наследуется от Player)
class ComputerPlayer extends Player {
  Random random;
  
  ComputerPlayer(String name) 
      : random = Random(),
        super(name);
  
  // Метод для размещения кораблей компьютером
  @override
  int placeShips() {
    print('Компьютер расставляет корабли...');
    int shipCount = 0;
    List<int> shipSizes = [4, 3, 3, 2, 2, 2, 1, 1, 1, 1];
    
    for (int size in shipSizes) {
      bool placed = false;
      int attempts = 0;
      int maxAttempts = 500;
      
      while (!placed && attempts < maxAttempts) {
        int row = random.nextInt(Player.BOARD_SIZE);
        int col = random.nextInt(Player.BOARD_SIZE);
        bool horizontal = random.nextBool();
        
        if (canPlaceShip(size, row, col, horizontal)) {
          placeShip(size, row, col, horizontal);
          shipCount += size;
          placed = true;
        }
        attempts++;
      }
    }
    
    updateDisplayBoard();
    print('Компьютер расставил свои корабли.');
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
                cellsToCheck.add([nr, nc]);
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
  
  // Метод для хода компьютера
  @override
  bool makeMove(Player opponent) {
    print('\n=== Ход компьютера ===');
    
    // Простая стратегия: случайный выбор
    while (true) {
      int row = random.nextInt(Player.BOARD_SIZE);
      int col = random.nextInt(Player.BOARD_SIZE);
      
      // Проверяем, не стреляли ли уже сюда
      if (opponent.board[row][col] == Player.MISS || 
          opponent.board[row][col] == Player.HIT || 
          opponent.board[row][col] == Player.SUNK) {
        continue;
      }
      
      // Делаем выстрел
      print('Компьютер выстрелил в ${row+1} ${col+1}');
      bool hit = opponent.checkHit(row, col);
      if (hit) {
        print('Компьютер попал!');
        return true;
      } else {
        print('Компьютер промахнулся!');
        return false;
      }
    }
  }
}

