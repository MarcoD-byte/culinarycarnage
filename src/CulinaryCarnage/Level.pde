// Marco DalCanto
class Level {
  int level, currentEnemyCount, x;
  IntList enemyxPosition, enemyyPosition, levelEnemyCounts, enemyType;
  PImage L1, L2, L3, sc;
  boolean dead, win, finishedLastLevel;

  Level () {
    levelEnemyCounts = new IntList(0, 1, 1, 2, 1, 1);
    enemyxPosition = new IntList(400, 400, 400, 400, 400, width/2);
    enemyyPosition = new IntList(height/3, 2*height/3, 100, 500, 500, 500);
    enemyType = new IntList(1, 2, 1, 2, 4, 5);
    currentEnemyCount = 0;
    sc = loadImage("startscreen.png");
    L1 = loadImage("L1.png");
    L1.resize(800, 800);
    L2 = loadImage("L2.png");
    L2.resize(800, 800);
    L3 = loadImage("L3.png");
    L3.resize(800, 800);
    dead = false;
    win = false;
    finishedLastLevel = false;
    x= int(random(1, 4));
  }


  //PImage background01;

  //background01 = laodImage("url here");
  void level(int level) {
    if (dead) level = 100;
    if (level ==0) {
      // Tutorial level
      enemies.clear();
      spawn(0);
      //replace background with image
      background(sc);
      fill(#E89921, 95);
      textSize(30);
      textAlign(CENTER);
      rectMode(CENTER);
      text("Move with\nWASD", width/3, 150);
      text("Use space\nto attack", 2* width/3, 500);
      text("Enter kitchen\nhere", width-150, height/2-(height/5));
      text("Defeat All enemies \n to progress", width/2-50, height/2-50);
      text("Press 't' to spend\n4 coins and heal 1 heart", 200, 550);
      for (int i =0; i<4; i++) {
        triangle (width-(25*i) -125, height/2-25, width -(25*i) -125, height/2 -75, width - (25*i)-100, height/2-50);
      }
      fill(150, 50);
      textSize(15);
      text("Game made by Franklin, Jonah, Marco, and Sarah", width/2, height-100);
    } else if (level <99) {
      // First level
      if (level == 1 || level== 4 || level== 7) background(L1);
      if (level == 2 || level== 5 || level== 8) background (L2);
      if (level == 3 || level== 6 ||level==  9) background (L3);
      prompt(x);
      spawn(level);
     if (level+1 >= levelEnemyCounts.size() && levelComplete()) {
        finishedLastLevel = true;
      }
      println(finishedLastLevel);
    } else if (level ==99) {
      // Win screen
      win = true;
      enemies.clear();
      background(100);
      fill(25);
      textSize(30);
      text("You win!!!", width/2, height/2-50);
      text("You have $" + ui.money + " coins", width/2, height/2+50);
      fill(175);
      textSize(15);
      text("Walk right to restart", width/2, height - 100);
      finishedLastLevel = false;
      
    } else if (level ==100) {
      // You died end screen
      enemies.clear();
      background(10);
      fill(#E89921, 95);
      textSize(30);
      textAlign(CENTER);
      text("You Died", width/3, 100);
      text("Walk right to \n re-start", 2* width/3, 100);
      dead = false;
    }
  }

  void spawn(int level) {
    for (int i= 0; levelEnemyCounts.get(level)>currentEnemyCount; i++) {
      //println(i);
      int a =0;
      for (int k = 0; k<level; k++) {
        a += levelEnemyCounts.get(k);
      }
      enemies.add(new Enemy(enemyxPosition.get(a+i), enemyyPosition.get(a+i), enemyType.get(a+i)));
      currentEnemyCount++;
    }
  }

  boolean levelComplete () {
    if (enemies.size() == 0) {
      return true;
    } else {
      return false;
    }
  }
  void prompt (int x) {
    fill(#E89921, 95);
    textSize(30);
    textAlign(CENTER);
    rectMode(CENTER);
    if (levelComplete()) {
      if (!finishedLastLevel) {
        if (x ==1) text("EXIT \nThis way", width-150, height/2-(height/5));
        else if (x==2) text("Keep \ngoing!", width-150, height/2-(height/5));
        else if (x==3) text("Continue on\nYour way", width-150, height/2-(height/5));
        else if (x ==4) text("Nice Work\nDon't give up!", width-150, height/2-(height/5));
      } else text("That was\nthe last!", width-150, height/2-(height/5));
      for (int i =0; i<4; i++) {
        triangle (width-(25*i) -125, height/2-25, width -(25*i) -125, height/2 -75, width - (25*i)-100, height/2-50);
      }
    }
  }
}
