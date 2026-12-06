void initializeBoard(char[] board) {
  for (int i = 0; i < 9; i++) {
    board[i] = '\0';
  }
}

boolean checkWin(char[] board, char player) {
  int[][] winCombos = {
    {0, 1, 2}, {3, 4, 5}, {6, 7, 8},
    {0, 3, 6}, {1, 4, 7}, {2, 5, 8},
    {0, 4, 8}, {2, 4, 6}
  };
  for (int[] combo : winCombos) {
    if (board[combo[0]] == player && board[combo[1]] == player && board[combo[2]] == player) {
      return true;
    }
  }
  return false;
}

boolean isBoardFull(char[] board) {
  for (int i = 0; i < 9; i++) {
    if (board[i] == '\0') {
      return false;
    }
  }
  return true;
}

void makeComputerMove(char[] board, GameState state) {
  if (state.gameOver) {
    return;
  }

  int move = -1;
  for (int i = 0; i < 9; i++) {
    if (board[i] == '\0') {
      move = i;
      break;
    }
  }

  if (move != -1) {
    board[move] = 'X';

    if (checkWin(board, 'X')) {
      println("The computer won!");
      state.gameOver = true;
      return;
    }

    if (isBoardFull(board)) {
      println("Neither you nor the computer has won.");
      state.gameOver = true;
      return;
    }

    println("Game still in progress.");
  }
}
