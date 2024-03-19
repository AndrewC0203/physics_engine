int NUM_ORBS = 8;
int MIN_SIZE = 10;
int MAX_SIZE = 60;
float MIN_MASS = 10;
float MAX_MASS = 100;
float GRAVITY = 1;

int SPRING_LENGTH = 75;
float  SPRING_K = 0.005;

boolean moving;
boolean earthGravity;
boolean orbit;
boolean drag;

FixedOrb earth;
Orb[] Planets = new Orb[5];
Orb[] Draggie = new Orb[5];

OrbList slinky;

void setup() {
  size(600, 600);

  moving = true;
  earthGravity = false;
  orbit = false;
  drag = true;

  setupOrbit();
  setupDrag();
}//setup

void draw() {
  background(255);
  if (moving) {
    move();
  }
  display();
}//draw

void move() {
  if (orbit) {
    for (int i = 0; i < Planets.length; i++) {
      Planets[i].applyForce(Planets[i].getGravity(earth, GRAVITY));
      Planets[i].run();
    }
  }
  if (drag) {
    for (int i = 0; i < Draggie.length; i++) {
      if (Draggie[i].position.y < height/4 || (Draggie[i].position.y > height/2 - height/8 && Draggie[i].position.y > height/2 - height/8 + height/4) || (Draggie[i].position.y > height - height/4)) {
        Draggie[i].applyForce(Draggie[i].getDragForce(2.0));
      }
      Draggie[i].run();
      Draggie[i].bounce();
    }
  }
}

void display() {
  if (orbit) {
    for (int i = 0; i < Planets.length; i++) {
      Planets[i].display();
    }
    earth.display();
  }
  if (drag) {
    stroke(255);
    strokeWeight(0);
    fill(255, 255, 0);
    rect(0, 0, width, height/4);
    rect(0, height/2 - height/8, width, height/4);
    rect(0, height-height/4, width, height/4);
    for (int i = 0; i < Draggie.length; i++) {
      stroke(0);
      strokeWeight(1);
      Draggie[i].display();
    }
  }
}

void setupOrbit() {
  int distMult = 60;
  earth = new FixedOrb(width/2, height/2, 25, 10000);
  for (int i = 0; i < Planets.length; i++) {
    Planets[i] = new Orb(width / 2, height / 2 - i * distMult - distMult, 20, 50);
    Planets[i].velocity.x = sqrt(GRAVITY*earth.mass/(distMult+i*distMult));
  }
}

void setupDrag() {
  for (int i = 0; i < Draggie.length; i++) {
    Draggie[i] = new Orb(100*(1+i), height/2, 50, 100);
    Draggie[i].velocity.x = random(-2, 2);
    Draggie[i].velocity.y = random(-2, 2);
  }
}

void mousePressed() {
}//mousePressed

void keyPressed() {
  if (key == '1') {
    orbit = true;
  }
  if (key == '2') {
    drag = true;
  }
}//keyPressed



/*void displayMode() {
 //initial setup
 color c;
 textAlign(LEFT, TOP);
 textSize(15);
 noStroke();
 //red or green boxes
 c = moving ? color(0, 255, 0) : color(255, 0, 0);
 fill(c);
 rect(0, 0, 53, 20);
 c = earthGravity ? color(0, 255, 0) : color(255, 0, 0);
 fill(c);
 rect(60, 0, 101, 20);
 
 stroke(0);
 fill(0);
 text("MOVING", 1, 3);
 text("EARTH GRAVITY", 61, 3);
 
 }//displayMode*/
