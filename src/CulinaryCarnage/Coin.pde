class Coin {
  int x, y, t, ex, ey;


  Coin(int ex, int ey) {
    this. ex = ex;
    this. ey = ey;
    x = ex+= int(random(-50, 50));
    y= ey += int(random(-50, 50));
    t=0;
  }
  void display() {
    if (x < ex) ex -= 1;
    else if (x> ex) ex+=1;
    if (y<ey) ey-=1;
    else if (y>ex) ey+=1;
    image(coin, ex, ey);
    coin.play();
  }
  boolean isCollided(int px, int py){
    if (dist(px, py, x, y) < 25)return true; 
    else return false;
  }
  
}
