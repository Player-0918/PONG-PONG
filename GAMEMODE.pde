void gameMode() {
  background(bgColor);

  // Center Line
  stroke(255);
  strokeWeight(4);
  line(width/2, 0, width/2, height);

  // Movement
  movePaddles();

  // ai
  if (onePlayer) {
    aiMove();
  }

  // Handle reset timer
  if (ballWaiting) {
    if (millis() > resetTimer) {
      ballWaiting = false;
    }
  } else {
    moveBall();
  }

  // Draw paddles as rectangles (drawn from center)
  noStroke();
  rectMode(CENTER);

  fill(leftColor);
  rect(leftX, leftY, paddleW, paddleH, 8);

  fill(rightColor);
  rect(rightX, rightY, paddleW, paddleH, 8);

  rectMode(CORNER);

  // Draw ball
  fill(ballColor);
  ellipse(ballX, ballY, ballSize, ballSize);

  // Scores
  textAlign(CENTER, CENTER);
  fill(leftColor);
  textSize(40);
  text(leftScore, width/2 - 120, 60);

  fill(rightColor);
  text(rightScore, width/2 + 120, 60);

  // Win check
  if (leftScore >= 3 || rightScore >= 3) {
    mode = GAMEOVER;
  }
}
