class Player {
  //variables
  int x;
  int y;
  int w;
  int h;
  color c;
  boolean isMovingLeft;
  boolean isMovingRight;
  boolean isMovingUp;
  boolean isMovingDown;
  float speed;
  float speedHolder = speed;;
  float maxHealth = 5;
  float currentHealth = maxHealth;
  float playerDmg = 1;
  float playerSpeed = 15;
  float playerSpeedHolder = playerSpeed;

  boolean wasKilled;
  boolean onCooldown;
  boolean canAttack;

  int left;
  int right;
  int top;
  int bottom;

  //constructor
  Player(int startingX, int startingY, int startingW, int startingH) {
    x = startingX;
    y = startingY;
    w = startingW;
    h = startingH;

    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;

    isMovingLeft = false;
    isMovingRight = false;
    speed = 10;
    speedHolder = speed;

    wasKilled = false;
    onCooldown = false;
    canAttack = true;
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

    if (isMovingLeft == true) {
      x -= speed;
    }

    if (isMovingRight == true) {
      x += speed;
    }

    if (isMovingUp == true) {
      y -= speed;
    }

    if (isMovingDown == true) {
      y += speed;
    }

    if (bottom >= height) {
      isMovingDown = false;
    }

    if (top <= 0) {
      isMovingUp = false;
    }

    if (left <= 0) {
      isMovingLeft = false;
    }

    if (right >= width) {
      isMovingRight = false;
    }
  }

  void increaseMovSpeed() {
    speed = speed * 1.2;
    speedHolder = speed;
    currentHealth = maxHealth;
    travelersRest.stop();
  }

  void increaseHealth() {
    maxHealth = maxHealth * 2;
    currentHealth = maxHealth;
    travelersRest.stop();
    if(state == 18){
     dioTheme.stop(); 
    }
  }

  void increaseDamage() {
    playerDmg = playerDmg * 2;
    currentHealth = maxHealth;
    travelersRest.stop();
    dioTheme.stop(); 
  }

  void increaseAtkSpeed() {
    playerInterval = playerInterval * .7;
    playerSpeed = playerSpeed * 1.2;
    playerSpeedHolder = playerSpeed;
    currentHealth = maxHealth;
    travelersRest.stop();
    dioTheme.stop(); 
  }

  void playerCooldown() {
    if (onCooldown == true && playerCurrentTime - playerStartTime < playerInterval) {
      canAttack = false;
    } else {
      canAttack = true;
      onCooldown = false;
    }
  }

  void playerAttack() {
    playerCurrentTime = millis();
    if (key == ' ' && state >= 1 && state <= 21 && canAttack == true && onCooldown == false && keyPressed == true) {

      onCooldown = true;
      playerStartTime = millis();
      
      fistList.add( new Fist(jojo.x, jojo.top) );
      
      chamIdleAnimation.isAnimating = false;
      chamPunchAnimation.display(jojo.x, jojo.y);
      chamPunchAnimation.isAnimating = true;
    }
  }

  void died() {
    if (jojo.currentHealth <= 0) {
      wasKilled = true;
      if (wasKilled == true) {
        state = 23;
      }
    }
  }
}
