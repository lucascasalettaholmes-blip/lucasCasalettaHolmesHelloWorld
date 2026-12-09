class Enemy {
  //variables
  int x;
  int y;
  int w;
  int h;
  int speed = 5 + state * 2;
  int maxHealth = state * 2;
  int currentHealth = maxHealth;

  int left;
  int right;
  int top;
  int bottom;

  boolean wasKilled;

  boolean enemyAttack;
  
  boolean shouldRemove;

  //constructor
  Enemy(int startingX, int startingY, int startingW, int startingH) {
    x = startingX;
    y = startingY;
    w = startingW;
    h = startingH;

    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;

    wasKilled = false;
    enemyAttack = false;
    shouldRemove = false;
  }

  void render() {
    rectMode(CENTER);
    noFill();
    noStroke();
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
    
    holHorseWalkAnimation.display(x, y);
    holHorseWalkAnimation.isAnimating = true;
  }

  void attack() {
    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;
    if (currentTime - startTime >= enemyInterval &&
      left >= jojo.left - 50 && right <= jojo.right + 50) {
      enemyAttack = true;
      holHorseShootAnim.display(x, y);
      holHorseShootAnim.isAnimating = true;
    } else {
      enemyAttack = false;
    }
  }
}
