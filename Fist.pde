class Fist {
  //variables
  int x;
  int y;
  int size;
  int enemySpeed = 15 + state * 15;
  float enemyInterval = 5000 - state * 50;
  color c;

  int playerRange = 200;
  int enemyRange;
  
  int dio1PunchRange;
  int dio1KnifeRange;
  int dio1PunchDamage = 10;
  int dio1KnifeDamage = 15;

  boolean shouldRemove;

  int left;
  int right;
  int top;
  int bottom;

  float enemyDamage = state *1.2;

  //constructor
  Fist(int startingX, int startingY) {
    x = startingX;
    y = startingY;

    size = 25;

    enemySpeed = 15;

    shouldRemove = false;

    left = x - size/2;
    right = x + size/2;
    top = y - size/2;
    bottom = y + size/2;
  }

  void render() {
    square(x, y, size);
  }

  void enemyMove() {
    y += enemySpeed;
    left = x - size/2;
    right = x + size/2;
    top = y - size/2;
    bottom = y + size/2;
  }

  void playerMove() {
    y -= jojo.playerSpeed;
    left = x - size/2;
    right = x + size/2;
    top = y - size/2;
    bottom = y + size/2;
  }

  void playerCheckRemove() {
    if (top <= 0 || bottom >= height || bottom <= jojo.top - playerRange) {
      shouldRemove = true;
    }
  }

  void enemyCheckRemove(Enemy anEnemy) {
    enemyRange = anEnemy.bottom + 50 + state * 20;
    if (top <= 0 || bottom >= height || top >= enemyRange) {
      shouldRemove = true;
    }
  }
  
  void dioPunchCheckRemove(Dio dio1){
    dio1PunchRange = dio1.bottom + 100;
    if (top <= 0 || bottom >= height || top >= dio1PunchRange) {
      shouldRemove = true;
    }
  }
  
  void dioKnifeCheckRemove(Dio dio1){
    dio1PunchRange = dio1.bottom + 100;
    if (top <= 0 || bottom >= height) {
      shouldRemove = true;
    }
  }

  void collide(Enemy anEnemy) {
    //if the bullet collides with the enemy the flag the enemy to be removed
    if (top <= anEnemy.bottom &&
      bottom >= anEnemy.top&&
      left <= anEnemy.right &&
      right >= anEnemy.left) {
      anEnemy.currentHealth -= jojo.playerDmg;
      shouldRemove = true;
      starPlatinumPunch.play();
    }
  }

  void enemyCollide(Player jojo) {
    //if the bullet collides with the enemy the flag the enemy to be removed
    if (top <= jojo.bottom &&
      bottom >= jojo.top&&
      left <= jojo.right &&
      right >= jojo.left) {
      shouldRemove = true;
      emperorHit.play();
      jojo.currentHealth -= enemyDamage;
    }
  }

  void collide (Dio dio1) {
    if (top <= dio1.bottom &&
      bottom >= dio1.top&&
      left <= dio1.right &&
      right >= dio1.left) {
      dio1.currentHealth -= jojo.playerDmg;
      shouldRemove = true;
      starPlatinumPunch.play();
    }
  }
  
  
  void dioPunchCollide(Player jojo){
    if (top <= jojo.bottom &&
      bottom >= jojo.top&&
      left <= jojo.right &&
      right >= jojo.left) {
      shouldRemove = true;
      starPlatinumPunch.play();
      jojo.currentHealth -= dio1PunchDamage;
    }
  }
  
  void dioKnifeCollide(Player jojo){
    if (top <= jojo.bottom &&
      bottom >= jojo.top&&
      left <= jojo.right &&
      right >= jojo.left) {
      shouldRemove = true;
      jojo.currentHealth -= dio1KnifeDamage;
    }
  }
}
