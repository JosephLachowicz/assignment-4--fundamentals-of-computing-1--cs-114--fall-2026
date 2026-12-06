class GameState {
  boolean gameOver = false;
}

char[] board = new char[9];
GameState state = new GameState();

void setup() {
  size(500, 500);
  background(255);
  initializeBoard(board);

  makeComputerMove(board, state);
}

void draw() {
  background(255);
  drawGrid();
  drawBoard(board);
}

void keyPressed() {
  if (state.gameOver) {
    println("The game has ended.");
    return;
  }

  if (key >= '0' && key <= '8') {
    int square = key - '0';

    if (board[square] == '\0') {
      board[square] = 'O';

      if (checkWin(board, 'O')) {
        println("User wins!");
        state.gameOver = true;
        return;
      }

      if (isBoardFull(board)) {
        println("No one has won.");
        state.gameOver = true;
        return;
      }

      makeComputerMove(board, state);
    } else {
      println("Square already taken.");
    }
  } else {
    println("You did not press a number between 0-8.");
  }
}
