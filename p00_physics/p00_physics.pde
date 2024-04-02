int MIN_SIZE = 10;
int MAX_SIZE = 60;
float MIN_MASS = 10;
float MAX_MASS = 100;
float GRAVITY = 1;

int SPRING_LENGTH = 60;
float SPRING_K = 0.005;

boolean moving;
boolean earthGravity;
boolean bounce;
boolean orbit;
boolean drag;
boolean spring;
boolean bomb;
boolean chaos;

PImage bombImage;

// earth is for the gravity that pulls downward, sun is the orb that the planets orbit
FixedOrb earth, sun, chaosPlanet;
Orb[] Planets = new Orb[5];
Orb[] Draggie = new Orb[5];
Orb[] CPlanets = new Orb[5];

OrbList slinky = new OrbList();

ArrayList<Orb> bombies = new ArrayList<Orb>();
ArrayList<Exploders> explode = new ArrayList<Exploders>();
ArrayList<PVector> BlackHoles = new ArrayList<PVector>();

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
  setupchaos();
  moving = false;
  earthGravity = false;
  bounce = false;
  drag = false;
  orbit = false;
  spring = false;
  bomb = false;
  chaos = false;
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
    Draggie[i].velocity.x = random(-2, 2);
    Draggie[i].velocity.y = random(-2, 2);
  }
}

void setupSpring() {
  slinky.populate(10);
}

void setupBomb() {
  bombies = new ArrayList<Orb>();
  for (int i = 0; i < 20; i++) {
    int size = int(random(20, 30));
    bombies.add(new Orb(int(random(width - size)) + size, int(random(height - size)) + size, size, size));
  }
}

void setupchaos() {
  chaosPlanet = new FixedOrb(width/2, height/2, 25, 1000);
  int distMult = 50;
  for (int i = 0; i < CPlanets.length; i++) {
    int mass = int(random(20, 40));
    CPlanets[i] = new Orb(width / 2, height / 2 - i * distMult - distMult, mass, mass * 2);
    CPlanets[i].velocity.x = sqrt(GRAVITY*chaosPlanet.mass/(distMult+i*distMult));
  }
  BlackHoles = new ArrayList<PVector>();
  BlackHoles.add(new PVector(width/4, height/4));
  BlackHoles.add(new PVector(width*3/4, height/4));
  BlackHoles.add(new PVector(width/4, height*3/4));
  BlackHoles.add(new PVector(width*3/4, height*3/4));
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
      if(bounce) {
        Draggie[i].bounce();
      }
    }
  }
  if (spring) {
    slinky.applySprings(SPRING_LENGTH, SPRING_K);
    if(bounce) {
      slinky.bounce();
    }
    slinky.run();
  }
  if (bomb) {
    for (Orb o : bombies) {
      o.run();
      if(bounce) {
        o.bounce();
      }
      o.applyForce(o.getDragForce(.25));
    }
    explodeAnimation();
  }
  if (chaos) {
    for (int i = 0; i < CPlanets.length; i++) {
      for (int b = 0; b < BlackHoles.size(); b++) {
        if (frameCount % 10 == 0) {
          BlackHoles.get(b).add(new PVector(random(-2, 2), random(-2, 2)));
        }
        float dist = PVector.dist(BlackHoles.get(b), CPlanets[i].position);
        if (dist <= 25 + Planets[i].size) {
          CPlanets[i].applyForce(CPlanets[i].getDragForce(abs((50 - dist) / 20)));
        }
      }
      CPlanets[i].applyForce(CPlanets[i].getGravity(chaosPlanet, GRAVITY));
      if(bounce) {
        CPlanets[i].bounce();
      }
      CPlanets[i].run();
    }
    explodeAnimation();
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
    image(bombImage, mouseX - 25, mouseY - 25, 50, 50);
    for (Orb o : bombies) {
      o.display();
    }
  }
  if (chaos) {
    image(bombImage, mouseX - 25, mouseY - 25, 50, 50);
    for (int i = 0; i < CPlanets.length; i++) {
      CPlanets[i].display();
    }
    fill(255, 0, 0);
    chaosPlanet.display();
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
    for(Orb b: bombies) {
      b.applyForce(b.getBombForce(mouseX, mouseY, 1000000)); 
    }
    explode.add(new Exploders(mouseX, mouseY));
  }
  if (chaos && moving) {
    for(Orb b: CPlanets) {
      b.applyForce(b.getBombForce(mouseX, mouseY, 1000000)); 
    }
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
  if (key == 'b') {
    bounce = !bounce; 
  }
  if (key == '1') {
    reset();
    orbit = true;
  }
  if (key == '2') {
    reset();
    earthGravity = true;
    bounce = true;
    spring = true;
  }
  if (key == '3') {
    reset();
    earthGravity = true;
    bounce = true;
    drag = true;
  }
  if (key == '4') {
    reset();
    bounce = true;
    bomb = true;
  }
  if (key == '5') {
    reset();
    bounce = true;
    chaos = true;
  }
  if (key == '=') {
    BlackHoles.add(new PVector(random(width - 50) + 25, random(height - 50) + 25));
  }
  if (key == '-') {
    if(BlackHoles.size() > 0) {
      BlackHoles.remove(BlackHoles.size() - 1); 
    }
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
  c = bounce ? color(0, 255, 0) : color(255, 0, 0);
  fill(c);
  rect(168, 0, 60, 20);
  c = orbit ? color(0, 255, 0) : color(255, 0, 0);
  fill(c);
  rect(235, 0, 40, 20);
  c = spring ? color(0, 255, 0) : color(255, 0, 0);
  fill(c);
  rect(282, 0, 50, 20);
  c = drag ? color(0, 255, 0) : color(255, 0, 0);
  fill(c);
  rect(339, 0, 40, 20);
  c = bomb ? color(0, 255, 0) : color(255, 0, 0);
  fill(c);
  rect(386, 0, 40, 20);
  c = chaos ? color(0, 255, 0) : color(255, 0, 0);
  fill(c);
  rect(433, 0, 45, 20);
  stroke(0);
  fill(0);
  text("MOVING", 1, 3);
  text("EARTH GRAVITY", 62, 3);
  text("BOUNCE", 170, 3);
  text("ORBIT", 236, 3);
  text("SPRING", 284, 3);
  text("DRAG", 341, 3);
  text("BOMB", 387, 3);
  text("CHAOS", 434, 3);
}//displayMode
