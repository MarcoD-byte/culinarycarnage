// Marco DalCanto
class UI {
  //vars
  int health, heartCount, money;
  ArrayList<Heart> hearts = new ArrayList <Heart>();
  boolean mtint, dtint;
  Timer levelUp;
  
  
  //constructor
  UI (int health) {
    heartCount = 0;
    this.health = health;
    money = 0;
    mtint = false;
    dtint = false;
    levelUp = new Timer(500);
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
      
      
      // Display level
      fill(#E89921);
      if (levelUp.isFinished()){
       textSize(25); 
      }else textSize(50);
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
      textSize(25);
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
    }
  }
}
//void damaged() {
//  Heart h = hearts.get(health-1);
//  h.animate();
//}

// add method for cooldown timer
