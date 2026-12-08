// Franklin Roth

class Chef {
  // member variables
  PApplet parent;

  int x, y, angle, health, meleeDamage, speed, meleeCooldown, meleeAnim, meleeX, meleeY, dashCooldown, dashDuration, dashX, dashY, c1;
  float meleeAngle;
  PImage front, back, left, right;
  Timer playerInvFrames;

  Gif walkr, walkl, walkup, walkd;

  boolean movingUp = false;
  boolean movingDown = false;
  boolean movingRight = false;
  boolean movingLeft = false;
  boolean attacking = false;
  boolean dashing = false;
  boolean idle = true;

  // Construct member variables
  Chef(PApplet app) {
    x = width/2;
    y = width/2;
    meleeX = 0;
    meleeY = 0;
    angle = 1;
    health = 3;
    meleeDamage = 30;
    speed = 3;
    meleeCooldown = 75;
    meleeAnim = 25;
    meleeAngle = 0;
    dashCooldown = 125;
    dashDuration = 10;
    c1 = 255;

    playerInvFrames = new Timer(1000);
    playerInvFrames.start();

    front = loadImage("front-1x.png");
    back = loadImage("back-1x.png");
    left = loadImage("left-1x.png");
    right = loadImage("right-1x.png");

    walkr = new Gif(app, "walkr.gif");
    walkr.play();
    walkl = new Gif(app, "walkl.gif");
    walkl.play();
    walkup = new Gif(app, "walkup.gif");
    walkup.play();
    walkd = new Gif(app, "walkd.gif");
    walkd.play();
  }

  void display() {

    imageMode(CENTER);
    tint(255, c1, c1);

    if (angle == 1 && movingDown == true) {
      image(walkd, x, y);
    } else if (angle == 1) {
      image(front, x, y);
    }
    if (angle == 2 && movingUp == true) {
      image(walkup, x, y);
    } else if (angle == 2) {
      image(back, x, y);
    }
    if (angle == 3 && movingLeft == true) {
      image(walkl, x, y);
    } else if (angle == 3) {
      image(left, x, y);
    }
    if (angle == 4 && movingRight == true) {
      image(walkr, x, y);
    } else if (angle == 4 && movingRight == false) {
      image(right, x, y);
    }

    if (attacking == true) {
      attack.play();
      pushMatrix();

      translate(meleeX, meleeY);
      rotate(meleeAngle);

      image(attack, 0, 0);

      popMatrix();
      if (attack.currentFrame()>=3) {
        attacking = false;
      }
    }
    if (attacking == false) {
      attack.noLoop();
    }
    textAlign(CENTER);

    noTint();
    //text(health, x, y);
  }

  // Member methods

  void update() {
    meleeAnim--;
    meleeCooldown--;
    dashCooldown--;
    if (playerInvFrames.isFinished() == true) {
      c1 = 255;
    }

    if (angle == 1 || angle == 2 || angle == 3 || angle == 4) {
      dashY = 90;
      dashX = 90;
    }
    if (!keyPressed) {
      if (movingLeft == true || movingRight == true || movingUp == true || movingDown == true) {
        idle = true;
      } else {
        idle = false;
      }
    }

    if (idle == true) {
      speed = 0;
    } else {
      speed = 3;
    }

    if (angle == 2) {
      meleeAngle = 0;
      meleeY = y - 28;
      meleeX = x;
    }
    if (angle == 1) {
      meleeAngle = PI;
      meleeY = y + 28;
      meleeX = x;
    }
    if (angle == 3) {
      meleeAngle = -HALF_PI;
      meleeX = x - 28;
      meleeY = y;
    }
    if (angle == 4) {
      meleeAngle = HALF_PI;
      meleeX = x + 28;
      meleeY = y;
    }
    if (movingUp && movingRight == true) {
      meleeAngle = HALF_PI/2;
      meleeX = x + 28;
      meleeY = y - 28;
      dashX -= 15;
      dashY -= 15;
    }
    if (movingUp && movingLeft == true) {
      meleeAngle = -HALF_PI/2;
      meleeX = x - 28;
      meleeY = y - 28;
      dashX -= 15;
      dashY -= 15;
    }
    if (movingDown && movingRight == true) {
      meleeAngle = 10200;
      meleeX = x + 28;
      meleeY = y + 28;
      dashX -= 15;
      dashY -= 15;
    }
    if (movingDown && movingLeft == true) {
      meleeAngle = -10200;
      meleeX = x - 28;
      meleeY = y + 28;
      dashX -= 15;
      dashY -= 15;
    }

    if (movingUp == true) {
      angle = 2;
      y -= speed;
    }
    if (movingDown == true) {
      angle = 1;
      y += speed;
    }
    if (movingLeft == true) {
      angle = 3;
      x -= speed;
    }
    if (movingRight == true) {
      angle = 4;
      x += speed;
    }
  }

  boolean atREdge() {
    if (player.x>width-40) {
      return true;
    } else {
      return false;
    }
  }

  boolean atLEdge() {
    if (player.x<25) {
      return true;
    } else {
      return false;
    }
  }

  void relocate (int x, int y) {
    this.x = x;
    this.y = y;
  }

  void melee() {
    if (player.meleeCooldown < 1) {
      meleeCooldown = pu01.cooldown;
      meleeAnim--;

      if (player.meleeAnim == 0) {
        attack.stop();
        meleeAnim = 25;
      }
      meleeCooldown = pu01.cooldown;
    } else {
      attacking = false;
    }
    if (meleeAnim < 1) {
      meleeAnim = 0;
    }
  }

  void takeDamage(int d) {
    if (playerInvFrames.isFinished() == true) {
      health -= d;
      //println("selfdamagetaken");
      c1 = 170;
      playerInvFrames.start();
    }
  }

  void dash() {
    dashCooldown = 125;
    dashCooldown--;
    dashDuration--;
    if (dashDuration > 0) {
      if (angle == 1) {
        y += dashY;
      }
      if (angle == 2) {
        y -= dashY;
      }
      if (angle == 3) {
        x -= dashX;
      }
      if (angle == 4) {
        x += dashX;
      }

      if (movingUp && movingRight == true || movingUp && movingLeft == true) {
        y -= dashY;
      }
      if (movingDown && movingRight == true || movingDown && movingLeft == true) {
        y += dashY;
      }
    }

    if (dashDuration < 1) {
      dashing = false;
      dashDuration = 0;
    }
  }
}
