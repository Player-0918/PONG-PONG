void aiMove() {
  if (ballY < rightY - 10) {
    rightY -= 5;
  }
  if (ballY > rightY + 10) {
    rightY += 5;
  }
}
