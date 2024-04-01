int MIN_SIZE = 10;
int MAX_SIZE = 60;
float MIN_MASS = 10;
float MAX_MASS = 100;
float GRAVITY = 1;

int SPRING_LENGTH = 60;
float SPRING_K = 0.005;

boolean moving;
boolean earthGravity;
boolean orbit;
boolean drag;
boolean spring;
boolean bomb;
boolean combined;

PImage bombImage;

// earth is for the gravity that pulls downward, sun is the orb that the planets orbit
FixedOrb earth, sun;
Orb[] Planets = new Orb[5];
Orb[] Draggie = new Orb[5];
PVector[] BlackHoles = new PVector[4];

OrbList slinky = new OrbList();

ArrayList<Orb> bombies = new ArrayList<Orb>();
ArrayList<Exploders> explode = new ArrayList<Exploders>();

void setup() {
  size(600, 600);

  earth = new FixedOrb(width/2, height * 200, 1, 20000);

  bombImage = loadImage("bomb.png");

  reset();
  orbit = true;
}//setup

void draw() {
  background(255);
  if (moving) {
    move();
  }
  if (earthGravity) {
    if (drag) {
      applyGravity(Draggie);
    }
    if (spring) {
      slinky.applyGravity(earth, GRAVITY);
    }
    if (bomb) {
      for (Orb o : bombies) {
        o.applyForce(o.getGravity(earth, GRAVITY));
      }
    }
  }
  display();
  displayMode();
}//draw

//---------------------SETUPS---------------------//

void reset() {
  setupOrbit();
  setupSpring();
  setupDrag();
  setupBomb();
  setupCombined();
  moving = false;
  drag = false;
  orbit = false;
  spring = false;
  bomb = false;
  combined = false;
}

void setupOrbit() {
  int distMult = 50;
  sun = new FixedOrb(width/2, height/2, 25, 10000);
  for (int i = 0; i < Planets.length; i++) {
    int mass = int(random(20, 40));
    Planets[i] = new Orb(width / 2, height / 2 - i * distMult - distMult, mass, mass * 2);
    Planets[i].velocity.x = sqrt(GRAVITY*sun.mass/(distMult+i*distMult));
  }
}

void setupDrag() {
  for (int i = 0; i < Draggie.length; i++) {
    Draggie[i] = new Orb(100*(1+i), height/2, 50, 100);
    Draggie[i].velocity.x = random(1, 5);
    Draggie[i].velocity.y = random(1, 5);
  }
}

void setupSpring() {
  slinky.populate(10);
}

void setupBomb() {
  bombies = new ArrayList<Orb>();
  for (int i = 0; i < 20; i++) {
    int size = int(random(10, 50));
    bombies.add(new Orb(int(random(width - size)) + size, int(random(height - size)) + size, size, size));
  }
}

void setupCombined() {
  BlackHoles[0] = new PVector(width/4, height/4);
  BlackHoles[1] = new PVector(width*3/4, height/4);
  BlackHoles[2] = new PVector(width/4, height*3/4);
  BlackHoles[3] = new PVector(width*3/4, height*3/4);
  setupOrbit();
}

void applyGravity(Orb[] orbs) {
  for (int i = 0; i < orbs.length; i++) {
    orbs[i].applyForce(orbs[i].getGravity(earth, GRAVITY));
  }
}

//---------------------MOVE AND DISPLAY---------------------//

void move() {
  if (orbit) {
    for (int i = 0; i < Planets.length; i++) {
      Planets[i].applyForce(Planets[i].getGravity(sun, GRAVITY));
      Planets[i].run();
    }
  }
  if (drag) {
    for (int i = 0; i < Draggie.length; i++) {
      if (Draggie[i].position.y < height/4) {
        Draggie[i].applyForce(Draggie[i].getDragForce(3.0));
      }
      if (Draggie[i].position.y > height/2 - height/8 && Draggie[i].position.y < height/2 + height/8) {
        Draggie[i].applyForce(Draggie[i].getDragForce(2.0));
      }
      if (Draggie[i].position.y > height - height/4) {
        Draggie[i].applyForce(Draggie[i].getDragForce(-1.5));
      }
      Draggie[i].run();
      Draggie[i].bounce();
    }
  }
  if (spring) {
    slinky.applySprings(SPRING_LENGTH, SPRING_K);
    slinky.bounce();
    slinky.run();
  }
  if (bomb) {
    for (Orb o : bombies) {
      o.run();
      o.bounce();
      o.applyForce(o.getDragForce(.25));
    }
    explodeAnimation();
  }
  if (combined) {
    for (int i = 0; i < Planets.length; i++) {
      float dist1 = dist(width/4, height/4, Planets[i].position.x, Planets[i].position.y);
      float dist2 = dist(width*3/4, height/4, Planets[i].position.x, Planets[i].position.y);
      float dist3 = dist(width/4, height*3/4, Planets[i].position.x, Planets[i].position.y);
      float dist4 = dist(width*3/4, height*3/4, Planets[i].position.x, Planets[i].position.y);
      Planets[i].applyForce(Planets[i].getGravity(sun, GRAVITY));
      if (dist1<=25 || dist2<=25 || dist3<=25 || dist4<=25) {
        PVector dragForce = Planets[i].getDragForce(5.0);
        Planets[i].velocity.add(dragForce.mult(0.01));
      }
      for (int b = 0; b < BlackHoles.length; b++) {
        if (frameCount % 10 == 0) {
          BlackHoles[b].add(new PVector(random(-2, 2), random(-2, 2)));
        }
        float dist = PVector.dist(BlackHoles[b], Planets[i].position);
      }

      Planets[i].run();
    }
  }
}

void display() {
  if (orbit) {
    for (int i = 0; i < Planets.length; i++) {
      Planets[i].display();
    }
    sun.display();
  }
  if (drag) {
    stroke(255);
    strokeWeight(0);
    fill(255, 0, 255);
    rect(0, 0, width, height/4);
    fill(0, 255, 255);
    rect(0, height/2 - height/8, width, height/4);
    fill(0, 255, 0);
    rect(0, height-height/4, width, height/4);
    for (int i = 0; i < Draggie.length; i++) {
      stroke(0);
      strokeWeight(1);
      Draggie[i].display();
    }
  }
  if (spring) {
    slinky.display();
  }
  if (bomb) {
    image(bombImage, mouseX, mouseY, 50, 50);
    for (Orb o : bombies) {
      o.display();
    }
  }
  if (combined) {
    for (int i = 0; i < Planets.length; i++) {
      Planets[i].display();
    }
    fill(255, 0, 0);
    sun.display();
    fill(0);
    for (PVector b : BlackHoles) {
      circle(b.x, b.y, 50);
    }
  }
}

//---------------------EVENTS---------------------//

void mousePressed() {
  if (spring) {
    OrbNode o = slinky.getSelected(mouseX, mouseY);
    if (o != null) {
      slinky.switchOrb(o);
    }
  }
  if (bomb && moving) {
    Bomb b = new Bomb(mouseX, mouseY);
    b.explode(bombies);
    explode.add(new Exploders(mouseX, mouseY));
  }
}//mousePressed

void explodeAnimation() {
  for (Exploders e : explode) {
    if (!e.isDone()) {
      e.run();
    }
  }
}

void keyPressed() {
  if (key == 'g') {
    earthGravity = !earthGravity;
  }
  if (key == ' ') {
    moving = !moving;
  }
  if (key == '1') {
    reset();
    orbit = true;
  }
  if (key == '2') {
    reset();
    spring = true;
  }
  if (key == '3') {
    reset();
    drag = true;
  }
  if (key == '4') {
    reset();
    bomb = true;
  }
  if (key == '5') {
    reset();
    combined = true;
  }
}//keyPressed



void displayMode() {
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
  c = orbit ? color(0, 255, 0) : color(255, 0, 0);
  fill(c);
  rect(168, 0, 40, 20);
  c = spring ? color(0, 255, 0) : color(255, 0, 0);
  fill(c);
  rect(215, 0, 50, 20);
  c = drag ? color(0, 255, 0) : color(255, 0, 0);
  fill(c);
  rect(272, 0, 40, 20);
  c = bomb ? color(0, 255, 0) : color(255, 0, 0);
  fill(c);
  rect(319, 0, 40, 20);
  c = combined ? color(0, 255, 0) : color(255, 0, 0);
  fill(c);
  rect(366, 0, 70, 20);
  stroke(0);
  fill(0);
  text("MOVING", 1, 3);
  text("EARTH GRAVITY", 61, 3);
  text("ORBIT", 169, 3);
  text("SPRING", 216, 3);
  text("DRAG", 273, 3);
  text("BOMB", 320, 3);
  text("COMBINED", 366, 3);
}//displayMode
