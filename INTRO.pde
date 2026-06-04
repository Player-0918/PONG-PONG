void introMode() {
  background(#17DAFF);

  fill(#74FA08);
  textAlign(CENTER, CENTER);
  textSize(100);
  text("PONG-GAME 0.0", width/2, 140);

  // 1 Player Button
  fill(#FA7D00);
  stroke(0);
  rect(220, 300, 180, 80);

  fill(#00FACE);
  textSize(32);
  text("1 Player", 310, 340);

  // 2 Player Button
  fill(#A100FA);
  rect(500, 300, 180, 80);

  fill(#00FAF8);
  text("2 Player", 590, 340);

  textSize(20);
  fill(40);
  text("WELCOME TO STRAW-HAT PONG(?) ;)", width/2, 500);
}
