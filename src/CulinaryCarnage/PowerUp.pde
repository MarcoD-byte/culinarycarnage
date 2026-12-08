//Sarah Zhang
//To do: make powerup effects work
class PowerUp {
  int x, y, size, health, speed, harm, cooldown;
  boolean isHit, isCollected, isOpen, p1created, p2created;
  char type;
  PImage powUpi, chestCi, chestOi;

  // constructor
  PowerUp(int x, int y, char type) {
    this.x = x;
    this.y = y;
    size = 10;
    this.type = type;
    cooldown = 75;
    chestCi = loadImage("chestC.png");
    chestOi = loadImage("chestO.png");
    p1created = false;
    p2created = false;
    if (type == 'a') {
      powUpi =  loadImage("cdPU.png");
    } else if (type == 'b') {
      powUpi =  loadImage("speedPU.png");
    }
    isOpen = false;
    isCollected = false;
  }
  //member methods
  void display() {
    fill(255);
    imageMode(CENTER);
    image(powUpi,x,y);
    if (isOpen == true) {
      image(chestOi, x, y);
      if (isClose(player) == true) {
        text("F to collect", x, y-30);
        if(type == 'a'){
        text("Attack Cooldown - 10", x, y-50);
        }else if (type == 'b'){
        text("Speed + 10", x, y-50);
        }
      }
    }
    if (type == 'a') {
      //replace placeholders
      fill(5);
      ellipse(x, y, size, size);
    } else if (type == 'b') {
      //replace placeholders
      fill(100);
      ellipse(x, y, size, size);
    }
    if (isOpen == false) {

      image(chestCi, x, y);
      if (isClose(player) == true) {
        text("F to open", x, y-30);
      }
    }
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
