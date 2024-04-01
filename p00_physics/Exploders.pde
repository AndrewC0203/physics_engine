class Exploders {
  PVector start;
  PVector[] explodees = new PVector[36];
  
  int col = 0;
  float size = 20;

  float time;

  Exploders(int x, int y) {
    start = new PVector(x, y);
    time = 5;
    for (int i = 0; i < explodees.length; i++) {
      explodees[i] = new PVector(start.x, start.y);
    }
  }

  void run() {
    for (int i = 0; i < explodees.length; i++) {
      PVector add = new PVector(time * cos(radians(i * 10)), time * sin(radians(i * 10)));
      explodees[i].add(add);
      fill(255, col, 0);
      circle(explodees[i].x, explodees[i].y, size);
    }
    time -= .1;
    size-= .25;
    col+= 2;
  }
  
  boolean isDone() {
    return time < 0; 
  }
}
