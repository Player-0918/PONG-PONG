void moveBall() {
  ballX += ballVX;
  ballY += ballVY;

  // Top and bottom bounce
  if (ballY <= ballSize/2 || ballY >= height - ballSize/2) {
    ballVY *= -1;
  }

  // Left paddle collision (AABB)
  if (ballVX < 0) {
    float pLeft  = leftX - paddleW/2;
    float pRight = leftX + paddleW/2;
    float pTop   = leftY - paddleH/2;
    float pBot   = leftY + paddleH/2;

    if (ballX - ballSize/2 < pRight &&
        ballX + ballSize/2 > pLeft  &&
        ballY + ballSize/2 > pTop   &&
        ballY - ballSize/2 < pBot) {

      ballX = pRight + ballSize/2; // push ball out
      ballVX *= -1;

      float offset = (ballY - leftY) / (paddleH/2);
      ballVY = offset * 7;
    }
  }

  // Right paddle collision (AABB)
  if (ballVX > 0) {
    float pLeft  = rightX - paddleW/2;
    float pRight = rightX + paddleW/2;
    float pTop   = rightY - paddleH/2;
    float pBot   = rightY + paddleH/2;

    if (ballX + ballSize/2 > pLeft  &&
        ballX - ballSize/2 < pRight &&
        ballY + ballSize/2 > pTop   &&
        ballY - ballSize/2 < pBot) {

      ballX = pLeft - ballSize/2; // push ball out
      ballVX *= -1;

      float offset = (ballY - rightY) / (paddleH/2);
      ballVY = offset * 7;
    }
  }

  // Score Left
  if (ballX > width) {
    leftScore++;
    resetBall();
     println("PLAYER 1 UP 1 BABY, WOOO");
  }

  // Score Right
  if (ballX < 0) {
    rightScore++;
    resetBall();
    println("PLAYER 2 UP 1 BABY, H*LL YEAH");
  }
}



void resetBall() {
  ballX = width/2;
  ballY = height/2;

  ballVX = random(1) < 0.5 ? 5 : -5;
  ballVY = random(-4, 4);

  // Non-blocking 500ms pause
  resetTimer = millis() + 500;
  ballWaiting = true;
}
