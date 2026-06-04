void movePaddles() {
  // Left Paddle
  if (wPressed) leftY -= paddleSpeed;
  if (sPressed) leftY += paddleSpeed;

  // Right Paddle
  if (!onePlayer) {
    if (upPressed) rightY -= paddleSpeed;
    if (downPressed) rightY += paddleSpeed;
  }

  // Keep on screen
  leftY = constrain(leftY, paddleH/2, height - paddleH/2);
  rightY = constrain(rightY, paddleH/2, height - paddleH/2);
}
