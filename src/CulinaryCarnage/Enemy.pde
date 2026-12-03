// Jonah Gong
class Enemy {
  int x, y, size, health, maxHealth, damage, type, chargeSpeed, attackDurationTime, pfX, pfY;
  float speed;
  color c1;
  PImage enemyImage;
  boolean isAttacking, isStartedAttackDuration, isStartedAttackCd;
  char dir;
  Timer iFrames, moveCd, attackCd, attackDuration, staggerAttack;
  //Types define the type of enemy, 1 = carrot, 2 = onion, 3 = unfinished

  Enemy(int x, int y, int type) {
    this.c1 = 255;
    if (type == 1) {
      enemyImage = loadImage("carrot.png");
      speed = 2;
      size = 50;
      maxHealth = 2;
      health = 2;
      damage = 1;
      attackDurationTime = 600;
      
    }
    if (type == 2) {
      enemyImage = loadImage("onion.png");
      speed = 1;
      size = 75;
      maxHealth = 4;
      health = 4;
      damage = 2;
      attackDurationTime = 1500;
    }
    if (type == 3) {
      enemyImage = loadImage("onion.png");
      speed = 4;
      size = 75;
      maxHealth = 10;
      health = 10;
      damage = 2;
      attackDurationTime = 1500;
      pfX = int(random(0,500));
      pfY = int(random(0,500));
    }
    this.x = x;
    this.y = y;
    this.type = type;
    iFrames = new Timer(1000);
    moveCd = new Timer(800);
    attackCd = new Timer(4000);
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
    //jonah gong; health bar for enemy; currently incomplete
    rectMode(CORNER);
    //base rectangle for health bar
    fill(125);
    rect(x-10*maxHealth/2,y-40,maxHealth*10,7);
    //active health display
    fill(255,0,0);
    rect (x-10*maxHealth/2,y-40,health*10,7);
    noFill();
    imageMode (CENTER);
    textAlign (CENTER);
    tint(255,c1,c1);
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
      if (isAttacking == false | type == 2) {
        //enemy will not move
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
          if (type == 2){
            speed = 1;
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
