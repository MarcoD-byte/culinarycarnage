// Jonah Gong
class Enemy {
  int x, y, size, health, maxHealth, damage, type, chargeSpeed, attackDurationTime, pfX, pfY, attackCooldownTime, bossAttackType;
  float speed;
  color c1;
  PImage enemyImage;
  boolean isAttacking, isStartedAttackDuration, isStartedAttackCd, spawnEnemies1, spawnEnemies2, spawnProjectiles;
  char dir;
  Timer iFrames, moveCd, attackCd, attackDuration, staggerAttack;
  //Types define the type of enemy, 1 = carrot , 2 = onion, 3 = potato, 4 = potatoSplitter, 5 = boss enemy
  //carrot: These enemies are meant to be fast but with low health, with their main threat being their mobility and dash attack
  //onion: These enemies are meant to be slower and tankier, with their main threat being their health pool and increased speed attack
  //potato: These enemies are meant to be the simplest enemy, mostly used to teach players basic combat in early rooms,
  //and then to be annoying to deal with in combination with more difficult enemies
  //potato splitter: This enemy is large and tanky, but with almost no mobility. It also has the ability to split into three smaller potato enemies upon death
  //its main threats are its size and the enemies that it spawns upon death
  //boss: The boss enemy is the final boss to the game
  Enemy(int x, int y, int type) {
    this.c1 = 255;
    //carrot varient
    if (type == 1) {
      enemyImage = loadImage("carrot.png");
      speed = 2;
      size = 50;
      maxHealth = 2;
      health = 2;
      damage = 1;
      attackDurationTime = 600;
      attackCooldownTime = 3700;
    }
    //onion varient
    if (type == 2) {
      enemyImage = loadImage("onion.png");
      speed = 1;
      size = 75;
      maxHealth = 6;
      health = 6;
      damage = 2;
      attackDurationTime = 1500;
      attackCooldownTime = 4000;
    }
    //potato varient
    if (type == 3) {
      enemyImage = loadImage("potato.png");
      speed = 1;
      size = 50;
      maxHealth = 2;
      health = 2;
      damage = 2;
      attackDurationTime = 1500;
    }
    //splitter potato varient
    if (type == 4) {
      enemyImage = loadImage("potato.png");
      speed = 1;
      size = 200;
      maxHealth = 5;
      health = 5;
      damage = 2;
      attackDurationTime = 5000;
      attackCooldownTime = 1000;
    }
    if (type == 5) {
      enemyImage = loadImage("pot.png");
      speed = 4;
      size = 250;
      maxHealth = 20;
      health = 20;
      damage = 2;
      attackDurationTime = 3000;
      attackCooldownTime = 1500;
      bossAttackType = 1;
    }
    if (type == 6) {
      enemyImage = loadImage("slop.png");
      speed = 4;
      size = 50;
      maxHealth = 200;
      health = 200;
      damage = 2;
      attackDurationTime = 5000;
      attackCooldownTime = 1000;
    }

    this.x = x;
    this.y = y;
    this.type = type;
    iFrames = new Timer(1000);
    moveCd = new Timer(800);
    attackCd = new Timer(attackCooldownTime);
    attackDuration = new Timer(attackDurationTime);

    staggerAttack = new Timer(int(random(8000)));
    staggerAttack.start();
    isAttacking = false;
    isStartedAttackDuration = false;
    isStartedAttackCd = false;
    iFrames.start();
    dir = 'o';
    chargeSpeed = 7;
    enemyImage.resize(size, size);
  }

  void display() {
    //jonah gong; health bar for enemy
    if (type != 6) {
      rectMode(CORNER);
      //base rectangle for health bar
      fill(125);
      rect(x-10*maxHealth/2, y-(20+size/2), maxHealth*10, 7);
      //active health display
      fill(255, 0, 0);
      rect (x-10*maxHealth/2, y-(20+size/2), health*10, 7);
      noFill();
    }
    imageMode (CENTER);
    textAlign (CENTER);
    tint(255, c1, c1);
    image (enemyImage, x, y);
    noTint();
  }

  void move() {
    //enemy pathfinding when targeting random location on screen
    //enemy pathfinding when targeting player
    //x and y numbers to determine how far from player
    //enemy will move in the direction that has the most distance between them and the player
    int dx = (abs(player.x - x));
    int dy = (abs(player.y - y));
    //carrot enemy will stop normal movement when attacking
    if (isAttacking == false | type == 2 ) {
      //enemy will not move

      if (type == 5) {
        if (x <= 0 + size/2) {
          speed = 4;
        } else if (x >= 800 - size/2) {
          speed = -4;
        }
        x += speed;
        y = 200;
      } else if (type == 6) {
        y += speed;
      } else {
        if (moveCd.isFinished() == true) {
          if (dx > dy) {
            if (x<player.x) {
              x +=speed ;
            } else {
              x -= speed;
            }
          } else {
            if (y<player.y) {
              y +=speed ;
            } else {
              y -= speed;
            }
          }
        }
      }
    }
  }


  void takeDamage(int d) {
    if (iFrames.isFinished() == true) {
      health -= d;
      moveCd.start();
      println("damagetaken");
      iFrames.start();
    }
  }

  void attack() {
    if (staggerAttack.isFinished() == true) {
      //attack cooldown is finished, attack starts
      if (attackCd.isFinished() == true) {
        //triggers once when attack starts
        if (isStartedAttackDuration == false) {
          int dx = (abs(player.x - x));
          int dy = (abs(player.y - y));

          if (dx > dy) {
            if (x<player.x) {
              dir = 'r';
            } else {
              dir = 'l';
            }
          } else {
            if (y<player.y) {
              dir = 'd';
            } else {
              dir = 'u';
            }
          }
          isStartedAttackDuration = true;
          isAttacking = true;

          isStartedAttackCd = false;
          attackDuration.start();
          if (type == 3 || type == 4 || type == 6) {
            isAttacking = false;
          }
          if (type == 5) {
            if (bossAttackType == 1) {
              //shoots projectiles
              spawnProjectiles = true;
              isAttacking = false;
            }
            if (bossAttackType == 2) {
              //charge
            }
            if (bossAttackType == 3) {
              spawnProjectiles = true;
              //waits
            }
            if (bossAttackType == 4) {
              //spawns carrots & potatoes
              spawnEnemies1 = true;
              isAttacking = false;
            }
            if (bossAttackType == 5) {
              //waits
              spawnProjectiles = true;
              isAttacking = false;
            }
            if (bossAttackType == 6) {
              //shoots projectiles
              spawnProjectiles = true;
              isAttacking = false;
            }
            if (bossAttackType == 7) {
              //shoots projectiles
              spawnProjectiles = true;
              isAttacking = false;
            }
            if (bossAttackType == 8) {
              //spawns onions & potatoes
              spawnEnemies2 = true;
              isAttacking = false;
            }
            if (bossAttackType == 9) {
              //charge
            }
            if (bossAttackType == 10) {
              spawnProjectiles = true;
              //waits
            }
          }
        }
      }

      //attack duration is finished, attack cooldown starts and attack ends
      if (attackDuration.isFinished() == true) {
        //triggers once when attack duration is finished
        if (isStartedAttackCd == false) {
          isAttacking = false;
          isStartedAttackCd = true;
          isStartedAttackDuration = false;
          //onion speed reverts back to normal
          if (type == 2) {
            speed = 1;
          }
          if (type == 5) {
            bossAttackType ++;
            if (bossAttackType == 11) {
              bossAttackType = 1;
            }
          }
          //color change back to normal
          c1 = 255;
          attackCd.start();
        }
      }
      if (isAttacking == true) {
        //color change for attack
        c1 = 150;
        //carrot dash attack
        if (type == 1) {
          if (moveCd.isFinished() == true) {
            if (dir == 'r') {
              x += chargeSpeed;
            }
            if (dir == 'l') {
              x -= chargeSpeed;
            }
            if (dir == 'u') {
              y -= chargeSpeed;
            }
            if (dir == 'd') {
              y += chargeSpeed;
            }
          }
        }
        //onion speedup attack

        if (type == 2) {
          speed = 4;
        }

        //boss attack sequence
        if (type == 5) {
          if (bossAttackType == 2) {
            y += 5;
          }
          if (bossAttackType == 9) {
            y += 5;
          }
        }
      }
    }
  }


  boolean isHitPlayer(Chef c) {
    float d = dist(x, y, c.x, c.y) ;
    if (d<size/2+15) {
      moveCd.start();
      return true;
    } else {
      return false;
    }
  }
  boolean isHitPlayerMelee(Chef c) {
    float d = dist(x, y, c.meleeX, c.meleeY) ;
    if (d < 25+(size/2)) {
      if (c.attacking == true) {
        println("hitplayermelee");
        return true;
      } else {
        return false;
      }
    } else {

      return false;
    }
  }
}
