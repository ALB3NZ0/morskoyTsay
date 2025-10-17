// Импорты для работы с консолью и случайными числами
import 'dart:io';
import 'dart:math';

// Создаю переменную для случайных чисел
Random random = Random();

// Главная функция программы
void main() {
  print('=== Игра Крестики-Нолики ===');
  print('Привет! Это моя первая игра на Dart!');
  
  // Бесконечный цикл для повторной игры
  while (true) {
    // Получаю размер доски от пользователя
    int size = getBoardSize();
    
    // Получаю режим игры
    bool vsBot = getGameMode();
    
    // Случайно выбираю кто ходит первым
    String currentPlayer = random.nextBool() ? 'X' : 'O';
    print('Первым ходит игрок: $currentPlayer');
    
    // Создаю пустую доску
    List<List<String>> gameBoard = createEmptyBoard(size);
    
    // Основной игровой цикл
    bool gameFinished = false;
    while (!gameFinished) {
      // Показываю доску
      showBoard(gameBoard);
      
      // Если играем с ботом и сейчас ход бота
      if (vsBot && currentPlayer == 'O') {
        print("Ход компьютера...");
        makeBotMove(gameBoard, currentPlayer);
      } else {
        // Ход человека
        makeHumanMove(gameBoard, currentPlayer);
      }
      
      // Проверяю, выиграл ли кто-то
      if (checkWinner(gameBoard, currentPlayer)) {
        showBoard(gameBoard);
        print('Игрок $currentPlayer выиграл! Поздравляю!');
        gameFinished = true;
      } 
      // Проверяю, ничья ли
      else if (isBoardFull(gameBoard)) {
        showBoard(gameBoard);
        print('Ничья! Хорошая игра!');
        gameFinished = true;
      } 
      // Меняю игрока
      else {
        currentPlayer = (currentPlayer == 'X') ? 'O' : 'X';
      }
    }
    
    // Спрашиваю, хочет ли играть еще
    print('\nИгра окончена!');
    print('Play again? (y/n)');
    String? answer = stdin.readLineSync()?.toLowerCase();
    if (answer == 'y' || answer == 'yes') {
      print('\n' + '='*20 + '\n');
      continue; // Начинаем новую игру
    } else {
      print('Thanks for playing! Goodbye!');
      break; // Выходим из игры
    }
  }
}

// Функция для получения размера доски от пользователя
int getBoardSize() {
  while (true) {
    print('Какой размер доски хотите? (от 3 до 5)');
    String? input = stdin.readLineSync();
    
    // Проверяю, что пользователь что-то ввел
    if (input == null) {
      print('Попробуйте еще раз!');
      continue;
    }
    
    // Пытаюсь преобразовать в число
    int? size = int.tryParse(input.trim());
    
    // Проверяю, что число правильное
    if (size == null || size < 3 || size > 5) {
      print('Неправильный размер! Введите число от 3 до 5');
      continue;
    }
    
    return size;
  }
}

// Функция для выбора режима игры
bool getGameMode() {
  while (true) {
    print('Выберите режим игры:');
    print('1 - Два игрока (человек против человека)');
    print('2 - Против компьютера');
    print('Введите 1 или 2:');
    
    String? input = stdin.readLineSync();
    
    if (input == null) {
      print('Попробуйте еще раз!');
      continue;
    }
    
    if (input == '1') return false;
    if (input == '2') return true;
    
    print('Неправильный выбор! Введите 1 или 2');
  }
}

// Функция для создания пустой доски
List<List<String>> createEmptyBoard(int size) {
  List<List<String>> board = [];
  
  // Создаю строки доски
  for (int i = 0; i < size; i++) {
    List<String> row = [];
    // Заполняю каждую строку точками
    for (int j = 0; j < size; j++) {
      row.add('.');
    }
    board.add(row);
  }
  
  return board;
}

// Функция для показа доски на экране
void showBoard(List<List<String>> board) {
  // Показываю номера столбцов
  String header = '  ';
  for (int j = 1; j <= board.length; j++) {
    header += '$j ';
  }
  print(header);
  
  // Показываю строки доски
  for (int i = 0; i < board.length; i++) {
    print('${i+1} ${board[i].join(' ')}');
  }
  print('');
}

// Функция для хода человека
void makeHumanMove(List<List<String>> board, String player) {
  while (true) {
    print('Ход игрока $player');
    print('Введите номер строки и столбца (например: 1 2):');
    
    String? input = stdin.readLineSync();
    
    // Проверяю, что пользователь что-то ввел
    if (input == null || input.trim().isEmpty) {
      print('Введите два числа!');
      continue;
    }
    
    // Разделяю ввод на части
    List<String> parts = input.trim().split(' ');
    
    // Проверяю, что введено два числа
    if (parts.length != 2) {
      print('Нужно два числа! Например: 1 2');
      continue;
    }
    
    // Пытаюсь преобразовать в числа
    int? r = int.tryParse(parts[0]);
    int? c = int.tryParse(parts[1]);
    
    // Проверяю, что числа правильные
    if (r == null || c == null) {
      print('Введите числа!');
      continue;
    }
    
    if (r < 1 || r > board.length || c < 1 || c > board.length) {
      print('Числа должны быть от 1 до ${board.length}');
      continue;
    }
    
    r--; c--; // Переводим в индексы массива
    
    // Проверяю, что клетка свободна
    if (board[r][c] == '.') {
      board[r][c] = player;
      break;
    }
    print('Эта клетка уже занята! Выберите другую.');
  }
}

// Функция для хода компьютера (простая версия)
void makeBotMove(List<List<String>> board, String botPlayer) {
  String humanPlayer = botPlayer == 'X' ? 'O' : 'X';
  
  // Сначала пытаюсь выиграть
  for (int i = 0; i < board.length; i++) {
    for (int j = 0; j < board.length; j++) {
      if (board[i][j] == '.') {
        // Пробую поставить свой символ
        board[i][j] = botPlayer;
        if (checkWinner(board, botPlayer)) {
          return; // Если выиграл, оставляю этот ход
        }
        board[i][j] = '.'; // Иначе убираю
      }
    }
  }
  
  // Потом пытаюсь заблокировать человека
  for (int i = 0; i < board.length; i++) {
    for (int j = 0; j < board.length; j++) {
      if (board[i][j] == '.') {
        // Пробую поставить символ человека
        board[i][j] = humanPlayer;
        if (checkWinner(board, humanPlayer)) {
          board[i][j] = botPlayer; // Блокирую!
          return;
        }
        board[i][j] = '.'; // Иначе убираю
      }
    }
  }
  
  // Иначе делаю случайный ход
  List<List<int>> freeSpots = [];
  for (int i = 0; i < board.length; i++) {
    for (int j = 0; j < board.length; j++) {
      if (board[i][j] == '.') {
        freeSpots.add([i, j]);
      }
    }
  }
  
  if (freeSpots.isNotEmpty) {
    int randomIndex = random.nextInt(freeSpots.length);
    int row = freeSpots[randomIndex][0];
    int col = freeSpots[randomIndex][1];
    board[row][col] = botPlayer;
  }
}

// Функция для проверки победы
bool checkWinner(List<List<String>> board, String player) {
  int size = board.length;
  
  // Проверяю строки
  for (int i = 0; i < size; i++) {
    bool rowWin = true;
    for (int j = 0; j < size; j++) {
      if (board[i][j] != player) {
        rowWin = false;
        break;
      }
    }
    if (rowWin) return true;
  }
  
  // Проверяю столбцы
  for (int j = 0; j < size; j++) {
    bool colWin = true;
    for (int i = 0; i < size; i++) {
      if (board[i][j] != player) {
        colWin = false;
        break;
      }
    }
    if (colWin) return true;
  }
  
  // Проверяю главную диагональ (слева направо)
  bool diag1 = true;
  for (int i = 0; i < size; i++) {
    if (board[i][i] != player) {
      diag1 = false;
      break;
    }
  }
  if (diag1) return true;
  
  // Проверяю побочную диагональ (справа налево)
  bool diag2 = true;
  for (int i = 0; i < size; i++) {
    if (board[i][size - 1 - i] != player) {
      diag2 = false;
      break;
    }
  }
  
  return diag2;
}

// Функция для проверки, заполнена ли доска
bool isBoardFull(List<List<String>> board) {
  // Прохожу по всем клеткам доски
  for (int i = 0; i < board.length; i++) {
    for (int j = 0; j < board[i].length; j++) {
      // Если нашел пустую клетку, доска не заполнена
      if (board[i][j] == '.') {
        return false;
      }
    }
  }
  // Если все клетки заняты, доска заполнена
  return true;
}