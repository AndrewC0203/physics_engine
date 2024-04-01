class Bomb {
  PVector position;
  int force;
  
  Bomb(int x, int y) {
    position = new PVector(x, y);
    force = 1000000;
  }
  
  void explode(ArrayList<Orb> subjects) {
    for(Orb o: subjects) {
       float dist = this.position.dist(o.position);
       PVector dir = PVector.sub(o.position, this.position);
       dir.normalize();
       o.applyForce(new PVector(force * dir.x / dist / dist , force * dir.y / dist / dist));
    }
  }
}
