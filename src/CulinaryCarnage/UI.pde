// Marco DalCanto
class UI {
  //vars
  int health, heartCount, money;
  ArrayList<Heart> hearts = new ArrayList <Heart>();
  boolean mtint, dtint;
  
  
  //constructor
  UI (int health) {
    heartCount = 0;
    this.health = health;
    money = 0;
    mtint = false;
    dtint = false;
  }


  //methods


  void display() {
    if (!l1.dead) {
      this.health = player.health;
      // Display background square
      fill(#B76E25, 50);
      rectMode(CENTER);
      rect(630, 75, 300, 150, 10);
      fill(#D82809);
      textSize(25);
      textAlign(CENTER);
      text("Health", 550, 90);

      // display hearts
      heartCount = 0;
      hearts.clear();
      for (int i = 0; i<health; i++) {
        hearts.add(new Heart(50*i+510, 40));
        heartCount++;
      }
      for (int i = 0; hearts.size()>i; i++) {
        Heart h = hearts.get(i);
        h.display();
      }
      fill(#E89921);
      text("Level: "+level, 550, 130);

      // playerCooldown bar
      rectMode(CORNERS);
      noFill();
      stroke(3);
      rect(750, 100, 760, 20);
      noStroke();
      if (player.meleeCooldown>0) {
        if (mtint) fill (#7CB251, 3400/player.meleeCooldown);
        else fill(255/player.meleeCooldown*3.4+100);
        rect(750, 100, 760, 20+((75*player.meleeCooldown)/75));
      } else {
        if (mtint) fill(#7CB251);
        else fill(255);
        rect(750, 100, 760, 20);
      }
      noTint();
      // Display money count
      fill(#D6A51E);
      text("$" + money, 675, 45);



      // dash reload bar
      rectMode(CORNERS);
      noFill();
      stroke(3);
      rect(750, 100, 760, 20);
      noStroke();
      if (player.dashCooldown>0) {
        if (dtint) fill (#7CB251, 3400/player.dashCooldown);
        else fill(255/player.dashCooldown*3.4+100);
        rect(600, 150, 600+(125-player.dashCooldown), 140);
      } else {
        if (dtint) fill(#7CB251);
        else fill(255);
        rect(600, 150, 725, 140);
      }
      noTint();
      // Display money count
      fill(#D6A51E);
      text("$" + money, 675, 45);
    }
  }
}
//void damaged() {
//  Heart h = hearts.get(health-1);
//  h.animate();
//}

// add method for cooldown timer
