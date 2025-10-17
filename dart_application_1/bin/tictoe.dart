import 'dart:io';
import 'dart:math';

final Random _rand = Random();

void main(){
  stdout.writeln('=== Крестики-нолики(DART) ===');
  while(true){
    int size = _readBoardSize();
    int winLen = size;
    int mode = _readMode();
    bool playAgainstBot = (mode == 2);

    //рандом, кто будет идти первым
    String currentPlayer = _rand.nextBool() ? 'X' : 'O';
    stdout.writeln('Первый ходит: $currentPlayer');

    List<List<String>> board = List.generate(size, (_)=> List.filled(size, '.'));

    bool gameOver = false;
    while(!gameOver){
      _printBoard(board);
      if(playAgainstBot && currentPlayer == 'O'){
        //bot
        stdout.writeln("Ход робота ($currentPlayer)...");
        _botMove(board, currentPlayer, winLen);
      }
      else{
        //people
        _humanMove(board, currentPlayer);
      }

      // check win or draw
      if(_checkWin(board,currentPlayer,winLen)){
        _printBoard(board);
        stdout.writeln('$currentPlayer победил!');
        gameOver = true;
      }else if(_isBoardFull(board)){
        _printBoard(board);
        stdout.writeln('Ничья!');
        gameOver = true;
      } else{
        currentPlayer = (currentPlayer == 'X') ? 'O' : 'X';
      }
    }

    stdout.write('Сыграть еще раз? (y/n): ');
    String? again = stdin.readLineSync();
    if (again == null || again.trim().toLowerCase() != 'y') {
      stdout.writeln('Выход. Спасибо за игру');
      break;
    }
  }
}

int _readBoardSize(){
  while(true){
    stdout.write('Введите размер доски (3-9): ');
    String? line = stdin.readLineSync();
    if (line == null) continue;
    int? n = int.tryParse(line.trim());
    if (n == null || n < 3 || n > 9) {
      stdout.writeln('Неверный размер, попробуйте снова.');
      continue;
    }
    return n;
  }
}

int _readMode() {
  while (true) {
    stdout.writeln('Выберите режим:');
    stdout.writeln('1) Человек vs Человек');
    stdout.writeln('2) Человек vs Робот');
    stdout.write('Ваш выбор (1 или 2): ');
    String? line = stdin.readLineSync();
    if (line == null) continue;
    int? m = int.tryParse(line.trim());
    if (m == 1 || m == 2) {
      return m!;
    }
    stdout.writeln('Неверный выбор, попробуйте снова.');
  }
}

void _printBoard(List<List<String>> board) {
  int n = board.length;
  stdout.writeln('');
  // header columns
  stdout.write('   ');
  for (int j = 0; j < n; j++) {
    stdout.write('${j + 1} ');
  }
  stdout.writeln();
  for (int i = 0; i < n; i++) {
    stdout.write('${i + 1}  ');
    for (int j = 0; j < n; j++) {
      stdout.write('${board[i][j]} ');
    }
    stdout.writeln();
  }
  stdout.writeln('');
}

void _humanMove(List<List<String>> board, String player) {
  int n = board.length;
  while (true) {
    stdout.write("$player's turn. Введите строку и столбец (например: 1 2): ");
    String? line = stdin.readLineSync();
    if (line == null) continue;
    List<String> parts = line.trim().split(RegExp(r'\s+'));
    if (parts.length < 2) {
      stdout.writeln('Неверный ввод. Должно быть два числа.');
      continue;
    }
    int? r = int.tryParse(parts[0]);
    int? c = int.tryParse(parts[1]);
    if (r == null || c == null || r < 1 || r > n || c < 1 || c > n) {
      stdout.writeln('Координаты вне диапазона. Попробуйте снова.');
      continue;
    }
    if (board[r - 1][c - 1] != '.') {
      stdout.writeln('Клетка занята. Попробуйте другую.');
      continue;
    }
    board[r - 1][c - 1] = player;
    break;
  }
}

bool _isBoardFull(List<List<String>> board) {
  for (var row in board) {
    for (var cell in row) {
      if (cell == '.') return false;
    }
  }
  return true;
}

bool _checkWin(List<List<String>> board, String symbol, int winLen) {
  int n = board.length;
  // направления: вправо, вниз, диагональ вниз-вправо, диагональ вниз-влево
  List<List<int>> dirs = [
    [0, 1],
    [1, 0],
    [1, 1],
    [1, -1]
  ];

  for (int i = 0; i < n; i++) {
    for (int j = 0; j < n; j++) {
      if (board[i][j] != symbol) continue;
      for (var d in dirs) {
        int di = d[0], dj = d[1];
        int cnt = 1;
        int ii = i + di, jj = j + dj;
        while (ii >= 0 && ii < n && jj >= 0 && jj < n && board[ii][jj] == symbol) {
          cnt++;
          if (cnt >= winLen) return true;
          ii += di;
          jj += dj;
        }
      }
    }
  }
  return false;
}

void _botMove(List<List<String>> board, String botSymbol, int winLen) {
  String human = botSymbol == 'X' ? 'O' : 'X';
  int n = board.length;

  // 1) Ищем выигрышный ход для бота
  for (int i = 0; i < n; i++) {
    for (int j = 0; j < n; j++) {
      if (board[i][j] != '.') continue;
      board[i][j] = botSymbol;
      if (_checkWin(board, botSymbol, winLen)) {
        return;
      }
      board[i][j] = '.';
    }
  }

  // 2) Блокируем выигрыш соперника
  for (int i = 0; i < n; i++) {
    for (int j = 0; j < n; j++) {
      if (board[i][j] != '.') continue;
      board[i][j] = human;
      if (_checkWin(board, human, winLen)) {
        board[i][j] = botSymbol; // блокируем
        return;
      }
      board[i][j] = '.';
    }
  }

  // 3) Центр (если есть)
  int center = n ~/ 2;
  if (board[center][center] == '.') {
    board[center][center] = botSymbol;
    return;
  }

  // 4) Иначе случайный ход
  List<List<int>> freeCells = [];
  for (int i = 0; i < n; i++) {
    for (int j = 0; j < n; j++) {
      if (board[i][j] == '.') freeCells.add([i, j]);
    }
  }
  if (freeCells.isNotEmpty) {
    var pick = freeCells[_rand.nextInt(freeCells.length)];
    board[pick[0]][pick[1]] = botSymbol;
  }
}