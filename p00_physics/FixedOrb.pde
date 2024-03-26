class FixedOrb extends OrbNode {

  FixedOrb(int x, int y, int s, float m) {
    super(x, y, s, m);
    OrbNode = false;
    c = color(0);
  }//FixedOrb

  void run() {
    //do nothing!
  }//run

}//FixedOrb
