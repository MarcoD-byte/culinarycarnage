// Sarah Zhang

int level;
Enemy e1;
Chef player;
Level l1;
UI ui;
PowerUp pu01, p;
ArrayList<Enemy> enemies = new ArrayList <Enemy>();
ArrayList<PowerUp> powups = new ArrayList <PowerUp>();

import gifAnimation.*;

Gif attack;
Gif heart;

void setup() {
  background(220);
  size(800, 800);
  l1 = new Level();
  level = 0;
  player = new Chef(this);
  ui = new UI(player.health);
  attack = new Gif(this, "Melee.gif");
  heart = new Gif(this, "heart.gif");
  pu01 = new PowerUp(0,0 ,'a');
  powups.add( new PowerUp (width/3, height/2, 'a'));
}


void draw() {
 if (player.health<1){
    level=100;
    player.health=3;
  }  
  l1.level(level);
  for (PowerUp p : powups) {
    p.display();
  }
  player.update();
  player.display();
  ui.display();
  for (int i = 0; i < enemies.size(); i++) {
    Enemy e = enemies.get(i);
    e.display();
    e.move();
    e.attack();
    println(e.x + " " + e.y);
    if (e.isHitPlayer(player) == true) {
      println("hit");    
      player.takeDamage(1);
    } 
    if (e.isHitPlayerMelee(player) == true) {
      e.takeDamage(1);
    }
    if (e.health < 1) {
      enemies.remove(e);
      if (e.health < 1) {
            enemies.remove(e);
            if (e.type == 1) {
              ui.money ++;
            }else if (e.type == 2){
             ui.money+=2; 
            } 
          }
        if (e.type == 4){
         enemies.add(new Enemy(e.x+70,e.y,3));
         enemies.add(new Enemy(e.x,e.y-70,3));
         enemies.add(new Enemy(e.x-70,e.y+70,3));
       }
      }
  }

 //PowerUp display & collision 
  for (int i = 0; i<powups.size(); i++) {
    PowerUp p = powups.get(i);

    if (p.isCollected == true) {
      if (p.type == 'a') {
        // add to chef class
        //consider where to put variable
        pu01.cooldown -=20;
        powups.remove(p);
        ui.mtint = true;
      } else if (p.type == 'b') {
        //code for powerup b
      }
    }
  }

  //PowerUp creation
    if(l1.levelComplete()&& level ==1 && pu01.p1created == false) {
    powups.add( new PowerUp (width*2/3, height/2, 'a'));
    pu01.p1created = true;
    }


    // manage player movenemtn between levels
 if (player.atREdge()) {
    if (l1.levelComplete()) {
      l1.x = int(random(1, 4));
      l1.currentEnemyCount=0;
      player.relocate(25, 3*height/4);
      enemies.clear();
      if (l1.finishedLastLevel) level = 99;
      else if (!l1.finishedLastLevel && level == 100 || level == 99) {
        level = 0;
      } else {
        level++;
        ui.levelUp.start();

      }
    } else player.movingRight = false;
  } else if (player.atLEdge()) {
    player.movingLeft = false;
  }
   if ( player.y<25) {
     player.movingUp = false;
     player.relocate(player.x, 25);
   }
   if (player.y>(height-25)){
    player.movingDown =  false;
    player.relocate(player.x, height-25);
   }
  
  
}

void keyPressed() {
  if (key == 'w' && player.y>25) {
    if (player.movingDown == true) {
      player.movingDown = false;
    }
    player.movingUp = true;
  }
  if (key == 's' && player.y<(height-25)) {
    if (player.movingUp == true) {
      player.movingUp = false;
    }
    player.movingDown = true;
  }
  if (key == 'a' && !player.atLEdge()) {
    if (player.movingRight == true) {
      player.movingRight = false;
    }
    player.movingLeft = true;
  }
  if (key == 'd' && !player.atREdge()) {
    if (player.movingLeft == true) {
      player.movingLeft = false;
    }
    player.movingRight = true;
  }

  if (keyCode == 32) {
    if (player.meleeCooldown < 1) {
      player.attacking = true;
    } else {
      println("Cooldown: " + player.meleeCooldown);
    }
    attack.jump(0);
    player.melee();
  }
  if (key == 'f') {
    for (PowerUp p : powups) {
      if (p.isClose(player) == true) {
        if (p.isOpen == false) {
          p.isOpen = true;
        } else if (p.isCollected == false) {
          p.isCollected = true;
        }
      }
    }
  }

  if (keyCode == 16) {
    if (player.dashCooldown < 1) {
      player.dash();
  }
}
}

void keyReleased() {
  if (key == 'w') player.movingUp = false;
  if (key == 's') player.movingDown = false;
  if (key == 'a') player.movingLeft = false;
  if (key == 'd') player.movingRight = false;
}
