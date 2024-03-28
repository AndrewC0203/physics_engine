class Bomb {
  PVector position;
  PVector force;
  
  Bomb(int x, int y, int m) {
    position = new PVector(x, y);
    force = new PVector(100, 100);
  }
  
  void explode(ArrayList<Orb> subjects) {
    for(Orb o: subjects) {
       float dist = this.position.dist(o.position);
       PVector dir = PVector.sub(other.position, this.position);
       dir.normalize();
       o.applyForce(new PVector(10 * force * dir.x / dist / dist, );
    }
  }
}
