// Класс для представления корабля
class Ship {
  int size; // Размер корабля (количество палуб)
  bool isHorizontal; // Горизонтально ли расположен корабль
  List<List<int>> cells; // Координаты клеток корабля
  int hits; // Количество попаданий
  bool isSunk; // Потоплен ли корабль
  
  // Конструктор корабля
  Ship({
    required this.size,
    required this.isHorizontal,
    List<List<int>>? cells,
  }) : cells = cells ?? [],
       hits = 0,
       isSunk = false;
  
  // Метод для проверки, потоплен ли корабль
  bool checkIfSunk() {
    if (hits >= size && !isSunk) {
      isSunk = true;
      return true;
    }
    return isSunk;
  }
  
  // Метод для добавления попадания
  void addHit() {
    hits++;
    checkIfSunk();
  }
  
  // Метод для получения соседних клеток вокруг корабля
  List<List<int>> getNeighboringCells(int boardSize) {
    List<List<int>> neighbors = [];
    Set<String> seen = {};
    
    for (var cell in cells) {
      int row = cell[0];
      int col = cell[1];
      
      // Проверяем все соседние клетки
      for (int dr = -1; dr <= 1; dr++) {
        for (int dc = -1; dc <= 1; dc++) {
          int nr = row + dr;
          int nc = col + dc;
          
          // Проверяем границы
          if (nr >= 0 && nr < boardSize && nc >= 0 && nc < boardSize) {
            String key = '$nr,$nc';
            
            // Проверяем, не является ли это клеткой самого корабля
            bool isShipCell = false;
            for (var shipCell in cells) {
              if (shipCell[0] == nr && shipCell[1] == nc) {
                isShipCell = true;
                break;
              }
            }
            
            // Если это не клетка корабля и еще не добавлена
            if (!isShipCell && !seen.contains(key)) {
              seen.add(key);
              neighbors.add([nr, nc]);
            }
          }
        }
      }
    }
    
    return neighbors;
  }
}


