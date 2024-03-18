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
FixedOrb earth;
Orb[] Planets = new Orb[5];

OrbList slinky;

void setup() {
  size(600, 600);

  moving = true;
  earthGravity = false;
  orbit = true;
  
  setupOrbit();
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
}


void display() {
  if (orbit) {
    for (int i = 0; i < Planets.length; i++) {
      Planets[i].display();
    }
    earth.display();
  }
}

void setupOrbit() {
  earth = new FixedOrb(width/2, height/2, 25, 10000);
  for (int i = 0; i < Planets.length; i++) {
    Planets[i] = new Orb(width / 2, height / 2 - i * 75 - 75, 20, 50);
    Planets[i].velocity.x = 5 - i;
  }
}

void mousePressed() {
}//mousePressed

void keyPressed() {
  if (key == '1') {
    orbit = true;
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
