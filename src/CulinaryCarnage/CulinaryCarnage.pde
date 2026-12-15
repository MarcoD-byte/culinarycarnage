// Sarah Zhang

int level;
Enemy e1;
Chef player;
Level l1;
UI ui;
PowerUp pu01, p;
ArrayList<Enemy> enemies = new ArrayList <Enemy>();
ArrayList<PowerUp> powups = new ArrayList <PowerUp>();
ArrayList <Coin> liveCoin = new ArrayList <Coin>();


import gifAnimation.*;

Gif attack;
Gif heart;
Gif coin;


void setup() {
  background(220);
  size(800, 800);
  l1 = new Level();
  level = 0;
  player = new Chef(this);
  ui = new UI(player.health);
  attack = new Gif(this, "Melee.gif");
  heart = new Gif(this, "heart.gif");
  coin  = new Gif (this, "coin.gif");
  pu01 = new PowerUp(0,0 ,'a');
  //powups.add( new PowerUp (width/3, height/2, 'a'));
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
    if (e.spawnEnemies1 == true) {
      enemies.add(new Enemy(10,400,3));
      enemies.add(new Enemy(800,500,3));
      enemies.add(new Enemy(100,400,1));
      e.spawnEnemies1 = false;
    }
    if (e.spawnEnemies2 == true) {
      enemies.add(new Enemy(10,400,3));
      enemies.add(new Enemy(800,500,4));
      enemies.add(new Enemy(800,400,3));
      e.spawnEnemies2 = false;
    }
    if (e.spawnProjectiles == true) {
      enemies.add(new Enemy(e.x, e.y, 6));
      enemies.add(new Enemy(e.x, e.y-100, 6));
      enemies.add(new Enemy(e.x, e.y-200, 6));

      e.spawnProjectiles = false;
    }
    if (e.y > 1500) {
      enemies.remove(e);
    }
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
          
          if (e.type == 1) {
          liveCoin.add(new Coin(e.x, e.y));
        } else if (e.type == 2) {
          liveCoin.add(new Coin(e.x, e.y));
          liveCoin.add(new Coin (e.x, e.y));
          //ui.money+=3;
        } else if (e.type == 3) {
          //ui.money ++;
        } else if (e.type == 4) {
          liveCoin.add(new Coin(e.x, e.y));
          liveCoin.add(new Coin(e.x, e.y));
          liveCoin.add(new Coin(e.x, e.y));
          enemies.add(new Enemy(e.x+70,e.y,3));
          enemies.add(new Enemy(e.x,e.y-70,3));
          enemies.add(new Enemy(e.x-70,e.y+70,3));
          //ui.money +=5;
        }
        enemies.remove(e);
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
        pu01.speed = 4;
        player.speed = pu01.speed;
        powups.remove(p);
      }else if (p.type == 'c') {
        player.health = 3;
        powups.remove(p);
      }
    }
  }

  //PowerUp creation
 if(l1.levelComplete()&& level ==1 && pu01.p1created == false) {
    powups.add( new PowerUp (width*2/3, height/2, 'a'));
    pu01.p1created = true;
  }
  
 if(l1.levelComplete()&& level ==2 && pu01.p2created == false) {
    powups.add( new PowerUp (width*2/3, height/2, 'b'));
    pu01.p2created = true;
  }
  
 if(l1.levelComplete()&& level ==3 && pu01.p3created == false) {
    powups.add( new PowerUp (width*2/3, height/2, 'a'));
    pu01.p3created = true;
  }

    // manage player movenemtn between levels
 if (player.atREdge()) {
    if (l1.levelComplete()) {
      l1.x = int(random(1, 4));
      l1.currentEnemyCount=0;
      player.relocate(25, 3*height/4);
      enemies.clear();
      powups.clear();
      if (l1.finishedLastLevel) level = 99;
      else if (!l1.finishedLastLevel && level == 100 || level == 99) {
        pu01.reset();
        player.speed = 3;
        ui.mtint = false;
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
   if (player.x<20) {
    player.movingLeft = false;
    player.relocate(20, player.y);
  }
  // update coins
  for (int i=0; i< liveCoin.size(); i++) {
    Coin  c = liveCoin.get(i);
    c.display();
    if (c.isCollided(player.x, player.y)) {
      ui.money++;
      liveCoin.remove(c);
    }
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
if (key == 'e') {
    if (ui.money >= 4 && player.health < 3) { 
      player.health ++; 
      ui.money -= 4;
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
