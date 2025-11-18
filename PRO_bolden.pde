//positionen af cirkel

float x, y;
float xspeed=20;
float yspeed=20;
//cirklens diamater
int dia=40;


//rect
float rxOne=50, ryOne;
float rHeight=150, rWidth=20;


void setup() {
  size(800, 800);
  x=width/2;
  y=height/2;
  ryOne=height/2;

  rectMode(CENTER);
}



void draw() {
  background(207);
  circle(x, y, dia);

  rect(rxOne, mouseY, rWidth, rHeight);
  x=x+xspeed;
  y=y+yspeed;

  if (x-dia/2<rxOne+rWidth/2 && y<mouseY+rHeight/2 && y>mouseY-rHeight/2) {
 xspeed=xspeed*-1;
  }

  if (x>width||x<0) {
    xspeed=xspeed*-1;
  }

  if (y>height||y<0) {
    yspeed=yspeed*-1;
  }
}
