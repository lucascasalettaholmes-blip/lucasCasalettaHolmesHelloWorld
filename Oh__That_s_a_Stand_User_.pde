//delcaring my vars
int state = 0;
color backgroundC = color(0);
int startTime;
int currentTime;
int playerStartTime;
int playerCurrentTime;
float enemyInterval = 5000 - state * 50;
float playerInterval = 2000;
int dioPunchInterval = 1000;
int dioKnivesInterval = 5000;
int zaWarudoInterval = 20000;
int zaWarudoLength = 5000;
int zaWarudoStartTime;
int zaWarudoCurrentTime;
int zaWarudoActivationStartTime;
int fCount;

import processing.sound.*;
Player jojo;
Button incMovSpeed;
Button incDamage;
Button incHealth;
Button incAtkSpeed;
ArrayList<Fist> fistList;
ArrayList<Enemy> enemyList;
ArrayList<Fist> enemyFistList;
ArrayList<Fist> dioFistList;
ArrayList<Fist> dioKnivesList;
SoundFile starPlatinumPunch;
SoundFile stardustCrusadersTheme;
SoundFile zaWarudo;
SoundFile travelersRest;
SoundFile dioTheme;
SoundFile timeBeginsToMove;
SoundFile emperorShoot;
SoundFile emperorHit;

PImage[] chamIdleImgs;
PImage[] chamPunchImgs;
PImage[] holHorseWalkImgs;
PImage[] holHorseShoot;

Animation chamIdleAnimation;
Animation chamPunchAnimation;
Animation holHorseWalkAnimation;
Animation holHorseShootAnim;

Dio dio1;
Dio dio2;
Dio dio3;

void setup() {
  size(1200, 800);

  //initialize my vars
  jojo = new Player (width/2, height - 250/2, 100, 250);
  incMovSpeed = new Button(width/5, height/2, 100, color(#00C66E));
  incDamage = new Button(width/5 + width/5, height/2, 100, color(#D80206));
  incHealth = new Button(width - width/5 - width/5, height/2, 100, color(#0256D8));
  incAtkSpeed = new Button(width - width/5, height/2, 100, color(#02EDEB));

  fistList = new ArrayList<Fist>();
  enemyList = new ArrayList<Enemy>();
  enemyFistList = new ArrayList<Fist>();

  dio1 = new Dio(width/2, 250, 100, 250, color(0, 255, 0));
  dio2 = new Dio(width/2, 125, 100, 250, color(0, 255, 0));
  dio3 = new Dio(width/2, 125, 100, 250, color(0, 255, 0));
  dioFistList = new ArrayList<Fist>();
  dioKnivesList = new ArrayList<Fist>();

  starPlatinumPunch = new SoundFile(this, "StarPlatinumPunch.mp3");
  stardustCrusadersTheme = new SoundFile(this, "StardustCrusadersTheme.mp3");
  zaWarudo = new SoundFile(this, "diosWorld.mp3");
  travelersRest = new SoundFile(this, "travelersWhoRest.mp3");
  dioTheme = new SoundFile(this, "DarkRebirth.mp3");
  timeBeginsToMove = new SoundFile(this, "timeResume.mp3");
  emperorShoot = new SoundFile(this, "HolHorseGunFire.mp3");
  emperorHit = new SoundFile(this, "EmperorHit.mp3");

  int numChamIdleImgs = 4;
  chamIdleImgs = new PImage[numChamIdleImgs];
  for (int index = 0; index < numChamIdleImgs; index ++) {
    chamIdleImgs[index] = loadImage("chameleos" + index + ".png");
  }

  int numChamPunchImgs = 3;
  chamPunchImgs = new PImage[numChamPunchImgs];
  for (int index = 0; index < numChamPunchImgs; index ++) {
    chamPunchImgs[index] = loadImage("ChameleosPunch" + index + ".png");
  }
  
  int numHolHorseWalkImgs = 4;
  holHorseWalkImgs = new PImage[numHolHorseWalkImgs];
  for (int index = 0; index < numHolHorseWalkImgs; index ++){
   holHorseWalkImgs[index] = loadImage("HolHorseWalk" + index + ".png");
  }
  
  int numHolHorseShootImgs = 4;
  holHorseShoot = new PImage[numHolHorseShootImgs];
  for (int index = 0; index < numHolHorseShootImgs; index ++){
   holHorseShoot[index] = loadImage("HolHorseShoot" + index + ".png");
  }

  chamIdleAnimation = new Animation(chamIdleImgs, .1, 1.5);
  chamPunchAnimation = new Animation(chamPunchImgs, .1, 2);
  holHorseWalkAnimation = new Animation(holHorseWalkImgs, .1, 1.5);
  holHorseShootAnim = new Animation(holHorseShoot, .1, 2);
}

void draw() {
  background(backgroundC);

  switch(state) {

  case 0:
    backgroundC = 0;
    textAlign(CENTER);
    fill(255, 0, 255);
    textSize(50);
    text("Oh! That's a Stand User", width/2, height/2 - 25);
    text("Press 'j' to continue", width/2, height/2 + 25);
    text("Current max health:", width/4, height/2 + 150);
    text(jojo.maxHealth, width/2 + 50, height/2 + 150);
    text("Current damage:", width/4, height/2 + 200);
    text(jojo.playerDmg, width/2 + 50, height/2 + 200);
    text("Current move speed:", width/4, height/2 + 250);
    text(jojo.speed, width/2 + 50, height/2 + 250);
    text("Current attack speed:", width/4, height/2 + 300);
    text(jojo.playerSpeed, width/2 + 50, height/2 + 300);
    text("Current attack cooldown:", width/4, height/2 + 350);
    text("2 seconds", width/2 + 75, height/2 + 350);
    text("You are a stand user.", width/2, 50);
    text("Your stand, Karma Chameleon, can adapt", width/2, 100);
    text("to the dangers of its environment.", width/2, 150);
    text("Adapt to Dio's army of Hol Horses", width/2, 200);
    text("and defeat him once and for all!", width/2, 250);
    if (!travelersRest.isPlaying()) {
      travelersRest.play();
    }
    break;

  case 1:
    backgroundC = 200;
    fill(255);
    jojo.render();
    chamIdleAnimation.display(jojo.x, jojo.y);
    chamIdleAnimation.isAnimating = true;
    jojo.move();
    jojo.playerCooldown();

    if (!stardustCrusadersTheme.isPlaying()) {
      stardustCrusadersTheme.play();
    }

    jojo.died();
    currentTime = millis();
    


    //for loop that goes through all fists
    for (Fist aFist : fistList) {
      fill(255);
      aFist.render();
      aFist.playerMove();
      aFist.playerCheckRemove();

      for (Enemy anEnemy : enemyList) {
        aFist.collide(anEnemy);
      }
    }


    for (Enemy anEnemy : enemyList) {
      fill(255, 0, 0);
      anEnemy.render();
      anEnemy.move();
      anEnemy.attack();

      for (Fist anEnemyFist : enemyFistList) {
        anEnemyFist.enemyCheckRemove(anEnemy);
      }
    }

    for (Fist anEnemyFist : enemyFistList) {
      anEnemyFist.enemyCollide(jojo);
      fill(#BAD6D6);
      anEnemyFist.render();
      anEnemyFist.enemyMove();
    }

    for (int i = enemyFistList.size()-1; i >= 0; i -= 1) {
      Fist anEnemyFist = enemyFistList.get(i);

      if (anEnemyFist.shouldRemove == true) {
        enemyFistList.remove(anEnemyFist);
      }

      if (i > 1) {
        anEnemyFist.shouldRemove = true;
      }
    }

    //for loop that removes unwanted fists
    for (int i = fistList.size()-1; i >= 0; i -= 1) {
      Fist aFist = fistList.get(i);

      if (aFist.shouldRemove == true) {
        fistList.remove(aFist);
      }
    }
    ////////////////////////ENEMY STUFFS
    for (int i = enemyList.size()-1; i >= 0; i -= 1) {
      Enemy anEnemy = enemyList.get(i);
      
      if(i > 1){
       anEnemy.shouldRemove = true; 
      }
      
      if(anEnemy.shouldRemove == true){
       enemyList.remove(anEnemy); 
      }

      if (anEnemy.currentHealth <= 0) {
        anEnemy.wasKilled = true;
      }

      if (anEnemy.wasKilled == true) {
        enemyList.remove(anEnemy);
        state = 2;
        stardustCrusadersTheme.stop();
      }

      if (anEnemy.enemyAttack == true) {
        holHorseShootAnim.isAnimating = true;
        enemyFistList.add( ( new Fist(anEnemy.x, anEnemy.y) ) );
        emperorShoot.play();
        
        startTime = millis();
      }
    }

    break;

  case 2:
    if (!travelersRest.isPlaying()) {
      travelersRest.play();
    }

    backgroundC = 0;

    incMovSpeed.render();

    incDamage.render();

    incHealth.render();

    incAtkSpeed.render();

    if (incMovSpeed.isPressed(width/5, height/2, 100) == true) {
      jojo.increaseMovSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 3;
    }
    if (incDamage.isPressed(width/5 + width/5, height/2, 100) == true) {
      jojo.increaseDamage();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 3;
    }
    if (incHealth.isPressed(width - width/5 - width/5, height/2, 100) == true) {
      jojo.increaseHealth();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 3;
    }
    if (incAtkSpeed.isPressed(width - width/5, height/2, 100) == true) {
      jojo.increaseAtkSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 3;
    }

    textAlign(CENTER);
    fill(255, 0, 255);
    textSize(50);
    text("Current max health:", width/4, height/2 + 150);
    text(jojo.maxHealth, width/2 + 50, height/2 + 150);
    text("Current damage:", width/4, height/2 + 200);
    text(jojo.playerDmg, width/2 + 50, height/2 + 200);
    text("Current move speed:", width/4, height/2 + 250);
    text(jojo.speed, width/2 + 50, height/2 + 250);
    text("Current attack speed:", width/4, height/2 + 300);
    text(jojo.playerSpeed, width/2 + 50, height/2 + 300);
    text("Blue doubles health, red doubles damage,", width/2, 50);
    text("green multiplies speed by 1.2,", width/2, 100);
    text("diamond increases attack speed by 1.2", width/2, 150);
    text("and lowers attack cooldown", width/2, 200);

    break;

  case 3:
    backgroundC = 200;
    fill(255);
    jojo.render();
    chamIdleAnimation.display(jojo.x, jojo.y);
    chamIdleAnimation.isAnimating = true;
    jojo.move();
    jojo.died();
    jojo.playerCooldown();
    jojo.playerAttack();
    currentTime = millis();

    if (!stardustCrusadersTheme.isPlaying()) {
      stardustCrusadersTheme.play();
    }

    //for loop that goes through all fists
    for (Fist aFist : fistList) {
      fill(255);
      aFist.render();
      aFist.playerMove();
      aFist.playerCheckRemove();

      for (Enemy anEnemy : enemyList) {
        aFist.collide(anEnemy);
      }
    }


    for (Enemy anEnemy : enemyList) {
      fill(255, 0, 0);
      anEnemy.render();
      anEnemy.move();
      anEnemy.attack();

      for (Fist anEnemyFist : enemyFistList) {
        anEnemyFist.enemyCheckRemove(anEnemy);
      }
    }

    for (Fist anEnemyFist : enemyFistList) {
      anEnemyFist.enemyCollide(jojo);
      fill(#BAD6D6);
      anEnemyFist.render();
      anEnemyFist.enemyMove();
    }

    for (int i = enemyFistList.size()-1; i >= 0; i -= 1) {
      Fist anEnemyFist = enemyFistList.get(i);

      if (anEnemyFist.shouldRemove == true) {
        enemyFistList.remove(anEnemyFist);
      }

      if (i > 1) {
        anEnemyFist.shouldRemove = true;
      }
    }


    //for loop that removes unwanted fists
    for (int i = fistList.size()-1; i >= 0; i -= 1) {
      Fist aFist = fistList.get(i);

      if (aFist.shouldRemove == true) {
        fistList.remove(aFist);
      }
    }
    ////////////////////////ENEMY STUFFS
    for (int i = enemyList.size()-1; i >= 0; i -= 1) {
      Enemy anEnemy = enemyList.get(i);

      if (anEnemy.currentHealth <= 0) {
        anEnemy.wasKilled = true;
      }

      if (anEnemy.wasKilled == true) {
        enemyList.remove(anEnemy);
        state = 4;
        enemyList.add(new Enemy(width/2, 250, 100, 250) );
        stardustCrusadersTheme.stop();
      }

      if (anEnemy.enemyAttack == true) {
        holHorseShootAnim.isAnimating = true;
        enemyFistList.add( ( new Fist(anEnemy.x, anEnemy.y) ) );
        emperorShoot.play();
        startTime = millis();
      }
    }

    break;

  case 4:
    backgroundC = 0;

    if (!travelersRest.isPlaying()) {
      travelersRest.play();
    }

    incMovSpeed.render();

    incDamage.render();

    incHealth.render();

    incAtkSpeed.render();

    if (incMovSpeed.isPressed(width/5, height/2, 100) == true) {
      jojo.increaseMovSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 5;
    }
    if (incDamage.isPressed(width/5 + width/5, height/2, 100) == true) {
      jojo.increaseDamage();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 5;
    }
    if (incHealth.isPressed(width - width/5 - width/5, height/2, 100) == true) {
      jojo.increaseHealth();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 5;
    }
    if (incAtkSpeed.isPressed(width - width/5, height/2, 100) == true) {
      jojo.increaseAtkSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 5;
    }

    textAlign(CENTER);
    fill(255, 0, 255);
    textSize(50);
    text("Current max health:", width/4, height/2 + 150);
    text(jojo.maxHealth, width/2 + 50, height/2 + 150);
    text("Current damage:", width/4, height/2 + 200);
    text(jojo.playerDmg, width/2 + 50, height/2 + 200);
    text("Current move speed:", width/4, height/2 + 250);
    text(jojo.speed, width/2 + 50, height/2 + 250);
    text("Current attack speed:", width/4, height/2 + 300);
    text(jojo.playerSpeed, width/2 + 50, height/2 + 300);
    text("Blue doubles health, red doubles damage,", width/2, 50);
    text("green multiplies speed by 1.2,", width/2, 100);
    text("diamond increases attack speed by 1.2", width/2, 150);
    text("and lowers attack cooldown", width/2, 200);

    break;

  case 5:
    backgroundC = 200;
    fill(255);
    jojo.render();
    chamIdleAnimation.display(jojo.x, jojo.y);
    chamIdleAnimation.isAnimating = true;
    jojo.move();
    jojo.died();
    jojo.playerCooldown();
    jojo.playerAttack();
    currentTime = millis();

    if (!stardustCrusadersTheme.isPlaying()) {
      stardustCrusadersTheme.play();
    }

    //for loop that goes through all fists
    for (Fist aFist : fistList) {
      fill(255);
      aFist.render();
      aFist.playerMove();
      aFist.playerCheckRemove();
      if (aFist.bottom <= jojo.top - 200) {
        aFist.shouldRemove = true;
      }

      for (Enemy anEnemy : enemyList) {
        aFist.collide(anEnemy);
      }
    }


    for (Enemy anEnemy : enemyList) {
      fill(255, 0, 0);
      anEnemy.render();
      anEnemy.move();
      anEnemy.attack();
      for (Fist anEnemyFist : enemyFistList) {
        anEnemyFist.enemyCheckRemove(anEnemy);
      }
    }

    for (Fist anEnemyFist : enemyFistList) {
      anEnemyFist.enemyCollide(jojo);
      anEnemyFist.render();
      fill(#BAD6D6);
      anEnemyFist.enemyMove();
    }

    for (int i = enemyFistList.size()-1; i >= 0; i -= 1) {
      Fist anEnemyFist = enemyFistList.get(i);

      if (anEnemyFist.shouldRemove == true) {
        enemyFistList.remove(anEnemyFist);
      }

      if (i > 1) {
        anEnemyFist.shouldRemove = true;
      }
    }


    //for loop that removes unwanted fists
    for (int i = fistList.size()-1; i >= 0; i -= 1) {
      Fist aFist = fistList.get(i);

      if (aFist.shouldRemove == true) {
        fistList.remove(aFist);
      }
    }
    ////////////////////////ENEMY STUFFS
    for (int i = enemyList.size()-1; i >= 0; i -= 1) {
      Enemy anEnemy = enemyList.get(i);

      if (anEnemy.currentHealth <= 0) {
        anEnemy.wasKilled = true;
      }

      if (anEnemy.wasKilled == true) {
        enemyList.remove(anEnemy);
        state = 6;
        enemyList.add(new Enemy(width/2, 250, 100, 250) );
        stardustCrusadersTheme.stop();
      }

      if (anEnemy.enemyAttack == true) {
        holHorseShootAnim.isAnimating = true;
        enemyFistList.add( ( new Fist(anEnemy.x, anEnemy.y) ) );
        emperorShoot.play();
        startTime = millis();
      }
    }

    break;

  case 6:
    backgroundC = 0;

    if (!travelersRest.isPlaying()) {
      travelersRest.play();
    }

    incMovSpeed.render();

    incDamage.render();

    incHealth.render();

    incAtkSpeed.render();

    if (incMovSpeed.isPressed(width/5, height/2, 100) == true) {
      jojo.increaseMovSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 7;
    }
    if (incDamage.isPressed(width/5 + width/5, height/2, 100) == true) {
      jojo.increaseDamage();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 7;
    }
    if (incHealth.isPressed(width - width/5 - width/5, height/2, 100) == true) {
      jojo.increaseHealth();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 7;
    }
    if (incAtkSpeed.isPressed(width - width/5, height/2, 100) == true) {
      jojo.increaseAtkSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 7;
    }

    textAlign(CENTER);
    fill(255, 0, 255);
    textSize(50);
    text("Current max health:", width/4, height/2 + 150);
    text(jojo.maxHealth, width/2 + 50, height/2 + 150);
    text("Current damage:", width/4, height/2 + 200);
    text(jojo.playerDmg, width/2 + 50, height/2 + 200);
    text("Current move speed:", width/4, height/2 + 250);
    text(jojo.speed, width/2 + 50, height/2 + 250);
    text("Current attack speed:", width/4, height/2 + 300);
    text(jojo.playerSpeed, width/2 + 50, height/2 + 300);
    text("Blue doubles health, red doubles damage,", width/2, 50);
    text("green multiplies speed by 1.2,", width/2, 100);
    text("diamond increases attack speed by 1.2", width/2, 150);
    text("and lowers attack cooldown", width/2, 200);

    break;

  case 7:
    backgroundC = 200;
    fill(255);
    jojo.render();
    chamIdleAnimation.display(jojo.x, jojo.y);
    chamIdleAnimation.isAnimating = true;
    jojo.move();
    jojo.died();
    jojo.playerCooldown();
    jojo.playerAttack();
    currentTime = millis();

    if (!stardustCrusadersTheme.isPlaying()) {
      stardustCrusadersTheme.play();
    }

    //for loop that goes through all fists
    for (Fist aFist : fistList) {
      fill(255);
      aFist.render();
      aFist.playerMove();
      aFist.playerCheckRemove();

      for (Enemy anEnemy : enemyList) {
        aFist.collide(anEnemy);
      }
    }


    for (Enemy anEnemy : enemyList) {
      fill(255, 0, 0);
      anEnemy.render();
      anEnemy.move();
      anEnemy.attack();

      for (Fist anEnemyFist : enemyFistList) {
        anEnemyFist.enemyCheckRemove(anEnemy);
      }
    }

    for (Fist anEnemyFist : enemyFistList) {
      anEnemyFist.enemyCollide(jojo);
      anEnemyFist.render();
      fill(#BAD6D6);
      anEnemyFist.enemyMove();
    }

    for (int i = enemyFistList.size()-1; i >= 0; i -= 1) {
      Fist anEnemyFist = enemyFistList.get(i);

      if (anEnemyFist.shouldRemove == true) {
        enemyFistList.remove(anEnemyFist);
      }

      if (i > 1) {
        anEnemyFist.shouldRemove = true;
      }
    }


    //for loop that removes unwanted fists
    for (int i = fistList.size()-1; i >= 0; i -= 1) {
      Fist aFist = fistList.get(i);

      if (aFist.shouldRemove == true) {
        fistList.remove(aFist);
      }
    }
    ////////////////////////ENEMY STUFFS
    for (int i = enemyList.size()-1; i >= 0; i -= 1) {
      Enemy anEnemy = enemyList.get(i);

      if (anEnemy.currentHealth <= 0) {
        anEnemy.wasKilled = true;
      }

      if (anEnemy.wasKilled == true) {
        enemyList.remove(anEnemy);
        state = 8;
        enemyList.add(new Enemy(width/2, 250, 100, 250) );
        stardustCrusadersTheme.stop();
      }

      if (anEnemy.enemyAttack == true) {
        holHorseShootAnim.isAnimating = true;
        enemyFistList.add( ( new Fist(anEnemy.x, anEnemy.y) ) );
        emperorShoot.play();
        startTime = millis();
      }
    }

    break;

  case 8:
    backgroundC = 0;

    if (!travelersRest.isPlaying()) {
      travelersRest.play();
    }

    incMovSpeed.render();

    incDamage.render();

    incHealth.render();

    incAtkSpeed.render();

    if (incMovSpeed.isPressed(width/5, height/2, 100) == true) {
      jojo.increaseMovSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 9;
    }
    if (incDamage.isPressed(width/5 + width/5, height/2, 100) == true) {
      jojo.increaseDamage();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 9;
    }
    if (incHealth.isPressed(width - width/5 - width/5, height/2, 100) == true) {
      jojo.increaseHealth();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 9;
    }
    if (incAtkSpeed.isPressed(width - width/5, height/2, 100) == true) {
      jojo.increaseAtkSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 9;
    }

    textAlign(CENTER);
    fill(255, 0, 255);
    textSize(50);
    text("Current max health:", width/4, height/2 + 150);
    text(jojo.maxHealth, width/2 + 50, height/2 + 150);
    text("Current damage:", width/4, height/2 + 200);
    text(jojo.playerDmg, width/2 + 50, height/2 + 200);
    text("Current move speed:", width/4, height/2 + 250);
    text(jojo.speed, width/2 + 50, height/2 + 250);
    text("Current attack speed:", width/4, height/2 + 300);
    text(jojo.playerSpeed, width/2 + 50, height/2 + 300);
    text("Blue doubles health, red doubles damage,", width/2, 50);
    text("green multiplies speed by 1.2,", width/2, 100);
    text("diamond increases attack speed by 1.2", width/2, 150);
    text("and lowers attack cooldown", width/2, 200);

    break;

  case 9:
    backgroundC = 200;
    fill(255);
    jojo.render();
    chamIdleAnimation.display(jojo.x, jojo.y);
    chamIdleAnimation.isAnimating = true;
    jojo.move();
    jojo.died();
    jojo.playerCooldown();
    jojo.playerAttack();
    currentTime = millis();

    if (!stardustCrusadersTheme.isPlaying()) {
      stardustCrusadersTheme.play();
    }

    //for loop that goes through all fists
    for (Fist aFist : fistList) {
      fill(255);
      aFist.render();
      aFist.playerMove();
      aFist.playerCheckRemove();

      for (Enemy anEnemy : enemyList) {
        aFist.collide(anEnemy);
      }
    }


    for (Enemy anEnemy : enemyList) {
      fill(255, 0, 0);
      anEnemy.render();
      anEnemy.move();
      anEnemy.attack();

      for (Fist anEnemyFist : enemyFistList) {
        anEnemyFist.enemyCheckRemove(anEnemy);
      }
    }

    for (Fist anEnemyFist : enemyFistList) {
      anEnemyFist.enemyCollide(jojo);
      anEnemyFist.render();
      fill(#BAD6D6);
      anEnemyFist.enemyMove();
    }

    for (int i = enemyFistList.size()-1; i >= 0; i -= 1) {
      Fist anEnemyFist = enemyFistList.get(i);

      if (anEnemyFist.shouldRemove == true) {
        enemyFistList.remove(anEnemyFist);
      }

      if (i > 1) {
        anEnemyFist.shouldRemove = true;
      }
    }


    //for loop that removes unwanted fists
    for (int i = fistList.size()-1; i >= 0; i -= 1) {
      Fist aFist = fistList.get(i);

      if (aFist.shouldRemove == true) {
        fistList.remove(aFist);
      }
    }
    ////////////////////////ENEMY STUFFS
    for (int i = enemyList.size()-1; i >= 0; i -= 1) {
      Enemy anEnemy = enemyList.get(i);

      if (anEnemy.currentHealth <= 0) {
        anEnemy.wasKilled = true;
      }

      if (anEnemy.wasKilled == true) {
        enemyList.remove(anEnemy);
        state = 10;
        enemyList.add(new Enemy(width/2, 250, 100, 250) );
        stardustCrusadersTheme.stop();
      }

      if (anEnemy.enemyAttack == true) {
        holHorseShootAnim.isAnimating = true;
        enemyFistList.add( ( new Fist(anEnemy.x, anEnemy.y) ) );
        emperorShoot.play();
        startTime = millis();
      }
    }


    break;

  case 10:
    backgroundC = 0;

    if (!travelersRest.isPlaying()) {
      travelersRest.play();
    }

    incMovSpeed.render();

    incDamage.render();

    incHealth.render();

    incAtkSpeed.render();

    if (incMovSpeed.isPressed(width/5, height/2, 100) == true) {
      jojo.increaseMovSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 11;
    }
    if (incDamage.isPressed(width/5 + width/5, height/2, 100) == true) {
      jojo.increaseDamage();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 11;
    }
    if (incHealth.isPressed(width - width/5 - width/5, height/2, 100) == true) {
      jojo.increaseHealth();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 11;
    }
    if (incAtkSpeed.isPressed(width - width/5, height/2, 100) == true) {
      jojo.increaseAtkSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 11;
    }

    textAlign(CENTER);
    fill(255, 0, 255);
    textSize(50);
    text("Current max health:", width/4, height/2 + 150);
    text(jojo.maxHealth, width/2 + 50, height/2 + 150);
    text("Current damage:", width/4, height/2 + 200);
    text(jojo.playerDmg, width/2 + 50, height/2 + 200);
    text("Current move speed:", width/4, height/2 + 250);
    text(jojo.speed, width/2 + 50, height/2 + 250);
    text("Current attack speed:", width/4, height/2 + 300);
    text(jojo.playerSpeed, width/2 + 50, height/2 + 300);
    text("Blue doubles health, red doubles damage,", width/2, 50);
    text("green multiplies speed by 1.2,", width/2, 100);
    text("diamond increases attack speed by 1.2", width/2, 150);
    text("and lowers attack cooldown", width/2, 200);

    break;

  case 11:
    backgroundC = 200;
    fill(255);
    jojo.render();
    chamIdleAnimation.display(jojo.x, jojo.y);
    chamIdleAnimation.isAnimating = true;
    jojo.move();
    jojo.died();
    jojo.playerCooldown();
    jojo.playerAttack();
    currentTime = millis();

    if (!stardustCrusadersTheme.isPlaying()) {
      stardustCrusadersTheme.play();
    }

    //for loop that goes through all fists
    for (Fist aFist : fistList) {
      fill(255);
      aFist.render();
      aFist.playerMove();
      aFist.playerCheckRemove();

      for (Enemy anEnemy : enemyList) {
        aFist.collide(anEnemy);
      }
    }


    for (Enemy anEnemy : enemyList) {
      fill(255, 0, 0);
      anEnemy.render();
      anEnemy.move();
      anEnemy.attack();

      for (Fist anEnemyFist : enemyFistList) {
        anEnemyFist.enemyCheckRemove(anEnemy);
      }
    }

    for (Fist anEnemyFist : enemyFistList) {
      anEnemyFist.enemyCollide(jojo);
      anEnemyFist.render();
      fill(#BAD6D6);
      anEnemyFist.enemyMove();
    }

    for (int i = enemyFistList.size()-1; i >= 0; i -= 1) {
      Fist anEnemyFist = enemyFistList.get(i);

      if (anEnemyFist.shouldRemove == true) {
        enemyFistList.remove(anEnemyFist);
      }

      if (i > 1) {
        anEnemyFist.shouldRemove = true;
      }
    }


    //for loop that removes unwanted fists
    for (int i = fistList.size()-1; i >= 0; i -= 1) {
      Fist aFist = fistList.get(i);

      if (aFist.shouldRemove == true) {
        fistList.remove(aFist);
      }
    }
    ////////////////////////ENEMY STUFFS
    for (int i = enemyList.size()-1; i >= 0; i -= 1) {
      Enemy anEnemy = enemyList.get(i);

      if (anEnemy.currentHealth <= 0) {
        anEnemy.wasKilled = true;
      }

      if (anEnemy.wasKilled == true) {
        enemyList.remove(anEnemy);
        state = 12;
        enemyList.add(new Enemy(width/2, 250, 100, 250) );
        stardustCrusadersTheme.stop();
      }

      if (anEnemy.enemyAttack == true) {
        holHorseShootAnim.isAnimating = true;
        enemyFistList.add( ( new Fist(anEnemy.x, anEnemy.y) ) );
        emperorShoot.play();
        startTime = millis();
      }
    }

    break;

  case 12:
    backgroundC = 0;

    if (!travelersRest.isPlaying()) {
      travelersRest.play();
    }

    incMovSpeed.render();

    incDamage.render();

    incHealth.render();

    incAtkSpeed.render();

    if (incMovSpeed.isPressed(width/5, height/2, 100) == true) {
      jojo.increaseMovSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 13;
    }
    if (incDamage.isPressed(width/5 + width/5, height/2, 100) == true) {
      jojo.increaseDamage();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 13;
    }
    if (incHealth.isPressed(width - width/5 - width/5, height/2, 100) == true) {
      jojo.increaseHealth();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 13;
    }
    if (incAtkSpeed.isPressed(width - width/5, height/2, 100) == true) {
      jojo.increaseAtkSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 13;
    }

    textAlign(CENTER);
    fill(255, 0, 255);
    textSize(50);
    text("Current max health:", width/4, height/2 + 150);
    text(jojo.maxHealth, width/2 + 50, height/2 + 150);
    text("Current damage:", width/4, height/2 + 200);
    text(jojo.playerDmg, width/2 + 50, height/2 + 200);
    text("Current move speed:", width/4, height/2 + 250);
    text(jojo.speed, width/2 + 50, height/2 + 250);
    text("Current attack speed:", width/4, height/2 + 300);
    text(jojo.playerSpeed, width/2 + 50, height/2 + 300);
    text("Blue doubles health, red doubles damage,", width/2, 50);
    text("green multiplies speed by 1.2,", width/2, 100);
    text("diamond increases attack speed by 1.2", width/2, 150);
    text("and lowers attack cooldown", width/2, 200);

    break;

  case 13:
    backgroundC = 200;
    fill(255);
    jojo.render();
    chamIdleAnimation.display(jojo.x, jojo.y);
    chamIdleAnimation.isAnimating = true;
    jojo.move();
    jojo.died();
    jojo.playerCooldown();
    jojo.playerAttack();
    currentTime = millis();

    if (!stardustCrusadersTheme.isPlaying()) {
      stardustCrusadersTheme.play();
    }

    //for loop that goes through all fists
    for (Fist aFist : fistList) {
      fill(255);
      aFist.render();
      aFist.playerMove();
      aFist.playerCheckRemove();

      for (Enemy anEnemy : enemyList) {
        aFist.collide(anEnemy);
      }
    }


    for (Enemy anEnemy : enemyList) {
      fill(255, 0, 0);
      anEnemy.render();
      anEnemy.move();
      anEnemy.attack();

      for (Fist anEnemyFist : enemyFistList) {
        anEnemyFist.enemyCheckRemove(anEnemy);
      }
    }

    for (Fist anEnemyFist : enemyFistList) {
      anEnemyFist.enemyCollide(jojo);
      anEnemyFist.render();
      fill(#BAD6D6);
      anEnemyFist.enemyMove();
    }

    for (int i = enemyFistList.size()-1; i >= 0; i -= 1) {
      Fist anEnemyFist = enemyFistList.get(i);

      if (anEnemyFist.shouldRemove == true) {
        enemyFistList.remove(anEnemyFist);
      }

      if (i > 1) {
        anEnemyFist.shouldRemove = true;
      }
    }


    //for loop that removes unwanted fists
    for (int i = fistList.size()-1; i >= 0; i -= 1) {
      Fist aFist = fistList.get(i);

      if (aFist.shouldRemove == true) {
        fistList.remove(aFist);
      }
    }
    ////////////////////////ENEMY STUFFS
    for (int i = enemyList.size()-1; i >= 0; i -= 1) {
      Enemy anEnemy = enemyList.get(i);

      if (anEnemy.currentHealth <= 0) {
        anEnemy.wasKilled = true;
      }

      if (anEnemy.wasKilled == true) {
        enemyList.remove(anEnemy);
        state = 14;
        enemyList.add(new Enemy(width/2, 250, 100, 250) );
        stardustCrusadersTheme.stop();
      }

      if (anEnemy.enemyAttack == true) {
        holHorseShootAnim.isAnimating = true;
        enemyFistList.add( ( new Fist(anEnemy.x, anEnemy.y) ) );
        emperorShoot.play();
        startTime = millis();
      }
    }

    break;

  case 14:
    backgroundC = 0;

    if (!travelersRest.isPlaying()) {
      travelersRest.play();
    }

    incMovSpeed.render();

    incDamage.render();

    incHealth.render();

    incAtkSpeed.render();

    if (incMovSpeed.isPressed(width/5, height/2, 100) == true) {
      jojo.increaseMovSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 15;
    }
    if (incDamage.isPressed(width/5 + width/5, height/2, 100) == true) {
      jojo.increaseDamage();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 15;
    }
    if (incHealth.isPressed(width - width/5 - width/5, height/2, 100) == true) {
      jojo.increaseHealth();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 15;
    }
    if (incAtkSpeed.isPressed(width - width/5, height/2, 100) == true) {
      jojo.increaseAtkSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 15;
    }

    textAlign(CENTER);
    fill(255, 0, 255);
    textSize(50);
    text("Current max health:", width/4, height/2 + 150);
    text(jojo.maxHealth, width/2 + 50, height/2 + 150);
    text("Current damage:", width/4, height/2 + 200);
    text(jojo.playerDmg, width/2 + 50, height/2 + 200);
    text("Current move speed:", width/4, height/2 + 250);
    text(jojo.speed, width/2 + 50, height/2 + 250);
    text("Current attack speed:", width/4, height/2 + 300);
    text(jojo.playerSpeed, width/2 + 50, height/2 + 300);
    text("Blue doubles health, red doubles damage,", width/2, 50);
    text("green multiplies speed by 1.2,", width/2, 100);
    text("diamond increases attack speed by 1.2", width/2, 150);
    text("and lowers attack cooldown", width/2, 200);

    break;

  case 15:
    backgroundC = 200;
    fill(255);
    jojo.render();
    chamIdleAnimation.display(jojo.x, jojo.y);
    chamIdleAnimation.isAnimating = true;
    jojo.move();
    jojo.died();
    jojo.playerCooldown();
    jojo.playerAttack();
    currentTime = millis();

    if (!stardustCrusadersTheme.isPlaying()) {
      stardustCrusadersTheme.play();
    }

    //for loop that goes through all fists
    for (Fist aFist : fistList) {
      fill(255);
      aFist.render();
      aFist.playerMove();
      aFist.playerCheckRemove();

      for (Enemy anEnemy : enemyList) {
        aFist.collide(anEnemy);
      }
    }


    for (Enemy anEnemy : enemyList) {
      fill(255, 0, 0);
      anEnemy.render();
      anEnemy.move();
      anEnemy.attack();

      for (Fist anEnemyFist : enemyFistList) {
        anEnemyFist.enemyCheckRemove(anEnemy);
      }
    }

    for (Fist anEnemyFist : enemyFistList) {
      anEnemyFist.enemyCollide(jojo);
      anEnemyFist.render();
      fill(#BAD6D6);
      anEnemyFist.enemyMove();
    }

    for (int i = enemyFistList.size()-1; i >= 0; i -= 1) {
      Fist anEnemyFist = enemyFistList.get(i);

      if (anEnemyFist.shouldRemove == true) {
        enemyFistList.remove(anEnemyFist);
      }

      if (i > 1) {
        anEnemyFist.shouldRemove = true;
      }
    }


    //for loop that removes unwanted fists
    for (int i = fistList.size()-1; i >= 0; i -= 1) {
      Fist aFist = fistList.get(i);

      if (aFist.shouldRemove == true) {
        fistList.remove(aFist);
      }
    }
    ////////////////////////ENEMY STUFFS
    for (int i = enemyList.size()-1; i >= 0; i -= 1) {
      Enemy anEnemy = enemyList.get(i);

      if (anEnemy.currentHealth <= 0) {
        anEnemy.wasKilled = true;
      }

      if (anEnemy.wasKilled == true) {
        enemyList.remove(anEnemy);
        state = 16;
        enemyList.add(new Enemy(width/2, 250, 100, 250) );
        stardustCrusadersTheme.stop();
      }

      if (anEnemy.enemyAttack == true) {
        holHorseShootAnim.isAnimating = true;
        enemyFistList.add( ( new Fist(anEnemy.x, anEnemy.y) ) );
        emperorShoot.play();
        startTime = millis();
      }
    }

    break;

  case 16:
    backgroundC = 0;

    if (!travelersRest.isPlaying()) {
      travelersRest.play();
    }

    incMovSpeed.render();

    incDamage.render();

    incHealth.render();

    incAtkSpeed.render();

    if (incMovSpeed.isPressed(width/5, height/2, 100) == true) {
      jojo.increaseMovSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 17;
    }
    if (incDamage.isPressed(width/5 + width/5, height/2, 100) == true) {
      jojo.increaseDamage();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 17;
    }
    if (incHealth.isPressed(width - width/5 - width/5, height/2, 100) == true) {
      jojo.increaseHealth();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 17;
    }
    if (incAtkSpeed.isPressed(width - width/5, height/2, 100) == true) {
      jojo.increaseAtkSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 17;
    }

    textAlign(CENTER);
    fill(255, 0, 255);
    textSize(50);
    text("Current max health:", width/4, height/2 + 150);
    text(jojo.maxHealth, width/2 + 50, height/2 + 150);
    text("Current damage:", width/4, height/2 + 200);
    text(jojo.playerDmg, width/2 + 50, height/2 + 200);
    text("Current move speed:", width/4, height/2 + 250);
    text(jojo.speed, width/2 + 50, height/2 + 250);
    text("Current attack speed:", width/4, height/2 + 300);
    text(jojo.playerSpeed, width/2 + 50, height/2 + 300);
    text("Blue doubles health, red doubles damage,", width/2, 50);
    text("green multiplies speed by 1.2,", width/2, 100);
    text("diamond increases attack speed by 1.2", width/2, 150);
    text("and lowers attack cooldown", width/2, 200);

    break;

  case 17:
    backgroundC = 200;
    fill(255);
    jojo.render();
    chamIdleAnimation.display(jojo.x, jojo.y);
    chamIdleAnimation.isAnimating = true;
    jojo.move();
    jojo.died();
    jojo.playerCooldown();
    jojo.playerAttack();
    currentTime = millis();

    if (!stardustCrusadersTheme.isPlaying()) {
      stardustCrusadersTheme.play();
    }

    //for loop that goes through all fists
    for (Fist aFist : fistList) {
      fill(255);
      aFist.render();
      aFist.playerMove();
      aFist.playerCheckRemove();

      for (Enemy anEnemy : enemyList) {
        aFist.collide(anEnemy);
      }
    }


    for (Enemy anEnemy : enemyList) {
      fill(255, 0, 0);
      anEnemy.render();
      anEnemy.move();
      anEnemy.attack();

      for (Fist anEnemyFist : enemyFistList) {
        anEnemyFist.enemyCheckRemove(anEnemy);
      }
    }

    for (Fist anEnemyFist : enemyFistList) {
      anEnemyFist.enemyCollide(jojo);
      anEnemyFist.render();
      fill(#BAD6D6);
      anEnemyFist.enemyMove();
    }

    for (int i = enemyFistList.size()-1; i >= 0; i -= 1) {
      Fist anEnemyFist = enemyFistList.get(i);

      if (anEnemyFist.shouldRemove == true) {
        enemyFistList.remove(anEnemyFist);
      }

      if (i > 1) {
        anEnemyFist.shouldRemove = true;
      }
    }


    //for loop that removes unwanted fists
    for (int i = fistList.size()-1; i >= 0; i -= 1) {
      Fist aFist = fistList.get(i);

      if (aFist.shouldRemove == true) {
        fistList.remove(aFist);
      }
    }
    ////////////////////////ENEMY STUFFS
    for (int i = enemyList.size()-1; i >= 0; i -= 1) {
      Enemy anEnemy = enemyList.get(i);

      if (anEnemy.currentHealth <= 0) {
        anEnemy.wasKilled = true;
      }

      if (anEnemy.wasKilled == true) {
        enemyList.remove(anEnemy);
        state = 18;
        enemyList.add(new Enemy(width/2, 250, 100, 250) );
        stardustCrusadersTheme.stop();
      }

      if (anEnemy.enemyAttack == true) {
        holHorseShootAnim.isAnimating = true;
        enemyFistList.add( ( new Fist(anEnemy.x, anEnemy.y) ) );
        emperorShoot.play();
        startTime = millis();
      }
    }

    break;

  case 18:
    backgroundC = 0;

    if (!dioTheme.isPlaying()) {
      dioTheme.play();
    }

    incMovSpeed.render();

    incDamage.render();

    incHealth.render();

    incAtkSpeed.render();

    if (incMovSpeed.isPressed(width/5, height/2, 100) == true) {
      jojo.increaseMovSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 19;
    }
    if (incDamage.isPressed(width/5 + width/5, height/2, 100) == true) {
      jojo.increaseDamage();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 19;
    }
    if (incHealth.isPressed(width - width/5 - width/5, height/2, 100) == true) {
      jojo.increaseHealth();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 19;
    }
    if (incAtkSpeed.isPressed(width - width/5, height/2, 100) == true) {
      jojo.increaseAtkSpeed();
      enemyList.add(new Enemy(width/2, 250, 100, 250) );
      state = 19;
    }
    
    textAlign(CENTER);
    fill(255, 0, 255);
    textSize(50);
    text("Current max health:", width/4, height/2 + 150);
    text(jojo.maxHealth, width/2 + 50, height/2 + 150);
    text("Current damage:", width/4, height/2 + 200);
    text(jojo.playerDmg, width/2 + 50, height/2 + 200);
    text("Current move speed:", width/4, height/2 + 250);
    text(jojo.speed, width/2 + 50, height/2 + 250);
    text("Current attack speed:", width/4, height/2 + 300);
    text(jojo.playerSpeed, width/2 + 50, height/2 + 300);
    text("Blue doubles health, red doubles damage,", width/2, 50);
    text("green multiplies speed by 1.2,", width/2, 100);
    text("diamond increases attack speed by 1.2", width/2, 150);
    text("and lowers attack cooldown", width/2, 200);

    break;

  case 19:
    backgroundC = 200;
    fill(255);
    jojo.render();
    chamIdleAnimation.display(jojo.x, jojo.y);
    chamIdleAnimation.isAnimating = true;
    jojo.move();
    jojo.died();
    jojo.playerCooldown();
    jojo.playerAttack();
    currentTime = millis();


    dio1.render();
    dio1.move();
    dio1.punch();

    for (Fist aDioFist : dioFistList) {
      aDioFist.dioPunchCollide(jojo);
      aDioFist.render();
      aDioFist.enemyMove();
      aDioFist.dioPunchCheckRemove(dio1);
    }

    if (dio1.throwPunch == true) {
      dioFistList.add( new Fist(dio1.x, dio1.bottom) );
    }

    for (int i = dioFistList.size()-1; i >= 0; i -= 1) {
      Fist aDioFist = dioFistList.get(i);

      if (aDioFist.shouldRemove == true) {
        dioFistList.remove(aDioFist);
      }

      if (i >= 1) {
        aDioFist.shouldRemove = true;
      }
    }

    if (dio1.currentHealth <= 0) {
      dio1.wasKilled = true;
    }

    if (dio1.wasKilled == true) {
      state = 20;
    }



    if (!stardustCrusadersTheme.isPlaying()) {
      stardustCrusadersTheme.play();
    }

    //for loop that goes through all fists
    for (Fist aFist : fistList) {
      fill(255);
      aFist.render();
      aFist.playerMove();
      aFist.playerCheckRemove();

      aFist.collide(dio1);
    }


    //for loop that removes unwanted fists
    for (int i = fistList.size()-1; i >= 0; i -= 1) {
      Fist aFist = fistList.get(i);

      if (aFist.shouldRemove == true) {
        fistList.remove(aFist);
      }
    }


    break;

  case 20:
    backgroundC = 200;
    fill(255);
    jojo.render();
    chamIdleAnimation.display(jojo.x, jojo.y);
    chamIdleAnimation.isAnimating = true;
    jojo.move();
    jojo.died();
    jojo.playerCooldown();
    jojo.playerAttack();
    currentTime = millis();


    dio2.render();
    dio2.move();
    dio2.punch();
    dio2.knives();

    for (Fist aDioFist : dioFistList) {
      aDioFist.dioPunchCollide(jojo);
      aDioFist.render();
      aDioFist.enemyMove();
      aDioFist.dioPunchCheckRemove(dio2);
    }

    if (dio2.throwPunch == true) {
      dioFistList.add( new Fist(dio2.x, dio2.bottom) );
    }

    for (int i = dioFistList.size()-1; i >= 0; i -= 1) {
      Fist aDioFist = dioFistList.get(i);

      if (aDioFist.shouldRemove == true) {
        dioFistList.remove(aDioFist);
      }

      if (i >= 1) {
        aDioFist.shouldRemove = true;
      }
    }

    for (Fist aKnife : dioKnivesList) {
      aKnife.dioKnifeCollide(jojo);
      aKnife.render();
      aKnife.enemyMove();
      aKnife.dioKnifeCheckRemove(dio2);
    }

    if (dio2.throwKnives == true) {
      dioKnivesList.add( new Fist(dio2.x, dio2.bottom) );
    }

    for (int i = dioKnivesList.size()-1; i >= 0; i -= 1) {
      Fist aKnife = dioKnivesList.get(i);

      if (aKnife.shouldRemove == true) {
        dioKnivesList.remove(aKnife);
      }

      if (i > 4) {
        aKnife.shouldRemove = true;
      }
    }

    if (dio2.currentHealth <= 0) {
      dio2.wasKilled = true;
    }

    if (dio2.wasKilled == true) {
      state = 21;
      fCount = 0;
    }

    if (!stardustCrusadersTheme.isPlaying()) {
      stardustCrusadersTheme.play();
    }


    //for loop that goes through all fists
    for (Fist aFist : fistList) {
      fill(255);
      aFist.render();
      aFist.playerMove();
      aFist.playerCheckRemove();

      aFist.collide(dio2);
    }


    //for loop that removes unwanted fists
    for (int i = fistList.size()-1; i >= 0; i -= 1) {
      Fist aFist = fistList.get(i);

      if (aFist.shouldRemove == true) {
        fistList.remove(aFist);
      }
    }

    break;

  case 21:
    backgroundC = 200;
    fill(255);
    jojo.render();
    chamIdleAnimation.display(jojo.x, jojo.y);
    chamIdleAnimation.isAnimating = true;
    jojo.move();
    jojo.died();
    jojo.playerCooldown();
    jojo.playerAttack();
    currentTime = millis();


    dio3.render();
    dio3.move();
    dio3.punch();
    dio3.knives();
    dio3.zaWarudo();

    //every frame
    fCount += 1;

    for (Fist aDioFist : dioFistList) {
      aDioFist.dioPunchCollide(jojo);
      aDioFist.render();
      aDioFist.enemyMove();
      aDioFist.dioPunchCheckRemove(dio2);
    }

    if (dio3.throwPunch == true) {
      dioFistList.add( new Fist(dio3.x, dio3.bottom) );
    }

    for (int i = dioFistList.size()-1; i >= 0; i -= 1) {
      Fist aDioFist = dioFistList.get(i);

      if (aDioFist.shouldRemove == true) {
        dioFistList.remove(aDioFist);
      }

      if (i >= 1) {
        aDioFist.shouldRemove = true;
      }
    }

    for (Fist aKnife : dioKnivesList) {
      aKnife.dioKnifeCollide(jojo);
      aKnife.render();
      aKnife.enemyMove();
      aKnife.dioKnifeCheckRemove(dio3);
    }

    if (dio3.throwKnives == true) {
      dioKnivesList.add( new Fist(dio3.x, dio3.bottom) );
    }

    for (int i = dioKnivesList.size()-1; i >= 0; i -= 1) {
      Fist aKnife = dioKnivesList.get(i);

      if (aKnife.shouldRemove == true) {
        dioKnivesList.remove(aKnife);
      }

      if (i > 4) {
        aKnife.shouldRemove = true;
      }
    }

    if (dio3.currentHealth <= 0) {
      dio2.wasKilled = true;
    }

    if (dio3.wasKilled == true) {
      state = 22;
    }

    if (!stardustCrusadersTheme.isPlaying()) {
      stardustCrusadersTheme.play();
    }


    //for loop that goes through all fists
    for (Fist aFist : fistList) {
      fill(255);
      aFist.render();
      aFist.playerMove();
      aFist.playerCheckRemove();

      aFist.collide(dio3);
    }


    //for loop that removes unwanted fists
    for (int i = fistList.size()-1; i >= 0; i -= 1) {
      Fist aFist = fistList.get(i);

      if (aFist.shouldRemove == true) {
        fistList.remove(aFist);
      }
    }

    break;

  case 22:
    backgroundC = 0;
    textAlign(CENTER);
    fill(255, 0, 255);
    textSize(50);
    text("You win!", width/2, height/2, 50);
    text("Press 'r' for the menu", width/2, height/2 + 100, 50);
    break;

  case 23:
    backgroundC = 0;
    textAlign(CENTER);
    fill(255, 0, 255);
    textSize(50);
    text("You lose!", width/2, height/2, 50);
    text("Press 'r' for the menu", width/2, height/2 + 100, 50);
    break;
  }
}


void keyPressed() {
  if (key == 'j' && state == 0) {
    state += 1;
    travelersRest.stop();
    enemyList.add(new Enemy(width/2, 250, 100, 250) );
    jojo.currentHealth = jojo.maxHealth;
  }

  if (key == 'a' && state >= 1 && key == 'a' && state <= 21) {
    jojo.isMovingLeft = true;
  }

  if (key == 'd' && state >= 1 && key == 'd' && state <= 21) {
    jojo.isMovingRight = true;
  }

  if (key == 'w' && state >= 1 && key == 'w' && state <= 21) {
    jojo.isMovingUp = true;
  }

  if (key == 's' && state >= 1 && key == 's' && state <= 21) {
    jojo.isMovingDown = true;
  }

  if (key == 'r' && state == 22) {
    stardustCrusadersTheme.stop();
    state = 0;
  }

  if (key == 'r' && state == 23) {
    state = 0;
    stardustCrusadersTheme.stop();
  }

  if (key == '8') {
    state = 19;
  }

  if (key == '9') {
    state = 20;
  }

  if (key == '0') {
    state = 21;
    travelersRest.stop();
  }

  jojo.playerAttack();
}

void keyReleased() {
  if (key == 'a' && state >= 1 && key == 'a' && state <= 21) {
    jojo.isMovingLeft = false;
  }

  if (key == 'd' && state >= 1 && key == 'd' && state <= 21) {
    jojo.isMovingRight = false;
  }

  if (key == 'w' && state >= 1 && key == 'w' && state <= 21) {
    jojo.isMovingUp = false;
  }

  if (key == 's' && state >= 1 && key == 's' && state <= 21) {
    jojo.isMovingDown = false;
  }
}
