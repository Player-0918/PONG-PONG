void gameOverMode() {
  background(bgColor);

  // Center Line
  stroke(255);
  strokeWeight(4);
  line(width/2, 0, width/2, height);

  textAlign(CENTER, CENTER);

  fill(leftColor);
  textSize(35);
  text(leftScore, width/2 - 120, 60);

  fill(rightColor);
  text(rightScore, width/2 + 120, 60);

  if (leftScore > rightScore) {
    fill(leftColor);
    textSize(60);
    text("LEFT WINS, LOL RIGHT LOSES :p", width/2, height/2);
  } else {
    fill(rightColor);
    textSize(40);
    text("RIGHT WINS, MWAHAHA LEFT, I AM THE DOMINANT ONE", width/2, height/2);
  }

  fill(255);
  textSize(24);
  text("Click to Restart", width/2, height - 80);
}
