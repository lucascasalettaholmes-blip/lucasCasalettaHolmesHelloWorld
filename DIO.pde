class Dio {
  //variables
  int x;
  int y;
  int w;
  int h;
  color c;
  int speed = 45;
  int maxHealth = 30;
  int currentHealth = maxHealth;
  int punchRange;

  int left;
  int right;
  int top;
  int bottom;

  boolean wasKilled;
  boolean throwPunch;
  boolean throwKnives;
  boolean timeStopped;
  boolean worldOnCooldown;

  boolean canPlayTimeStop = true;

  //constructor
  Dio (int startingX, int startingY, int startingW, int startingH, color dioC) {
    x = startingX;
    y = startingY;
    w = startingW;
    h = startingH;
    c = dioC;

    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;

    wasKilled = false;
    throwPunch = false;
    throwKnives = false;
    timeStopped = false;
    worldOnCooldown = false;
  }

  void render() {
    rectMode(CENTER);
    fill(c);
    rect(x, y, w, h);
  }

  void move() {
    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;

    x += speed;

    if (right >= width) {
      speed = -abs(speed);
    }

    if (left <= 0) {
      speed = abs(speed);
    }
  }

  void punch() {
    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;

    punchRange = bottom + 100;
    if (currentTime - startTime >= dioPunchInterval &&
      left >= jojo.left - 50 && right <= jojo.right + 50 && jojo.top <= punchRange) {
      throwPunch = true;
    } else {
      throwPunch = false;
    }
  }

  void knives() {
    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;
    if (currentTime - startTime >= dioKnivesInterval &&
      left >= jojo.left - 50 && right <= jojo.right + 50) {
      throwKnives = true;
    } else {
      throwKnives = false;
    }
  }

  void zaWarudo() {

    if (fCount >= 1500) {
      println("time has begun to move again");
      if(!timeBeginsToMove.isPlaying()){
       timeBeginsToMove.play(); 
      }
      timeStopped = false;
      canPlayTimeStop = true;
      fCount = 0;
      jojo.onCooldown = false;
      jojo.speed = jojo.speedHolder;
      jojo.playerSpeed = jojo.playerSpeedHolder;
    } else if (fCount >= 1100) {
      timeStopped = true;
      stardustCrusadersTheme.stop();

      if (fCount <= 1100) {
        if (!zaWarudo.isPlaying() && canPlayTimeStop == true) {
          zaWarudo.play();
          canPlayTimeStop = false;
        }
        jojo.playerSpeed = 0;
        jojo.speed = 0;
        println("test");
        stardustCrusadersTheme.play();
      }
    }
  }
}
