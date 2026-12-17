//Sarah Zhang
//
class PowerUp {
  
  //member variables
  int x, y, size, health, speed, harm, cooldown;
  boolean isHit, isCollected, isOpen, p1created, p2created, p3created;
  char type;
  PImage powUpi, chestCi, chestOi;

  // constructor
  PowerUp(int x, int y, char type) {
    this.x = x;
    this.y = y;
    size = 10;
    this.type = type;
    cooldown = 75;
    //speed = 5;
    chestCi = loadImage("chestC.png");
    chestOi = loadImage("chestO.png");
    p1created = false;
    p2created = false;
    p3created = false;
    if (type == 'a') {
      powUpi =  loadImage("cdPU.png");
    } else if (type == 'b') {
      powUpi =  loadImage("speedPU.png");
    } else if (type == 'c') {
      powUpi =  loadImage("healthPU.png");
    }
    isOpen = false;
    isCollected = false;
  }
  
  //member methods
  void display() {
    fill(255);
    textSize(12);
    if (isOpen == true) {
      image(chestOi, x, y);
      if (isClose(player) == true) {
        text("F to Collect", x, y-20);
        if(type == 'a'){
        text("Attack Cooldown - 10", x, y-30);
        }else if (type == 'b'){
        text("Speed + 1", x, y-30);
        }else if (type == 'c'){
        text("Refill Health", x, y-30);
        }
      }
    }
    imageMode(CENTER);
    image(powUpi,x,y,10,10);
    if (isOpen == false) {
      fill(255);
      image(chestCi, x, y);
      if (isClose(player) == true) {
        text("F to Open", x, y-30);
      }
    }
  }
  
  void reset(){
    cooldown = 75;
    p1created = false;
    p2created = false;
    p3created = false;
  }

  boolean isHit(Chef player) {
    float d = dist(x, y, player.x, player.y);
    if (d<25) {
      return true;
    } else {
      return false;
    }
  }

  boolean isClose(Chef player) {
    float d = dist(x, y, player.x, player.y);
    if (d<100) {
      return true;
    } else {
      return false;
    }
  }
}
