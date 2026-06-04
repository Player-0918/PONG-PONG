int mode;

// Modes
final int INTRO = 0;
final int GAME = 1;
final int PAUSE = 2;
final int GAMEOVER = 3;

// Ball
float ballX, ballY;
float ballVX, ballVY;
float ballSize = 20;

// Left Paddle
float leftX = 40;
float leftY;

// Right Paddle
float rightX;
float rightY;

float paddleW = 20;
float paddleH = 120;
float paddleSpeed = 6;

// Scores
int leftScore = 0;
int rightScore = 0;

// Controls
boolean wPressed, sPressed;
boolean upPressed, downPressed;

// ai
boolean onePlayer = true;

// Reset timer
int resetTimer = 0;
boolean ballWaiting = false;
boolean hehe = false;
// Colors
color bgColor = #087EFA;
color leftColor = #D108FA;
color rightColor = #74FA08;
color ballColor = #FEFFFC;
color textColor = #FF3366;



void setup() 
{
  size(900, 600);
  mode = INTRO;
  rightX = width - 60;
  resetGame();
}



void draw() {
  background(bgColor);

  if (mode == INTRO) {
    introMode();
  } else if (mode == GAME) {
    gameMode();
  } else if (mode == PAUSE) {
    pauseMode();
  } else if (mode == GAMEOVER) {
    gameOverMode();
  }
}
