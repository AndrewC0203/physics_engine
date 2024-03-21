class OrbList {

  OrbNode front;

  OrbList() {
    front = null;
  }//constructor

  void addFront(OrbNode o) {
    o.next = front;
    front = o;
    if(front.next != null) {
      front.next.previous = o;
    }
  }//addFront

  void populate(int n, boolean ordered) {
    if (front != null) {
      front.next = null;
    }
    for (; n > 0; n--) {
      int x = n  * SPRING_LENGTH - SPRING_LENGTH / 2;
      int y = height / 2;
      if(9 % n == 0) {
        addFront(new FixedOrb(x, y, int(random(MIN_SIZE, MAX_SIZE)), int(random(MIN_MASS, MAX_MASS)))); 
      } else {
        addFront(new OrbNode(x, y, int(random(MIN_SIZE, MAX_SIZE)), int(random(MIN_MASS, MAX_MASS))));
      if (ordered) {
        
      }
    }
  }//populate

  void display() {
    OrbNode o = front;
    while (o != null) {
      o.display();
      o = o.next;
    }
  }//display

  void applySprings(int springLength, float springK) {
    OrbNode o = front;
    while (o != null) {
      o.applySprings(springLength, springK);
      o = o.next;
    }
  }//applySprings

  void applyGravity(Orb other, float gConstant) {
    OrbNode o = front;
    while(o != null) {
      o.applyForce(o.getGravity(other, gConstant));
      o = o.next;
    }
  }//applySprings

  void run() {
    OrbNode o = front;
    while(o != null) {
      o.run();
      o = o.next;
    }
  }//applySprings

  void removeFront() {
    if(front.next != null) {
      front.next.previous = null;
      front = front.next;
    }
  }//removeFront

  OrbNode getSelected(int x, int y) {
    OrbNode o = front;
    while(o != null) {
      if(o.isSelected(x, y)) {
        return o; 
      }
      o = o.next;
    }
    return null;
  }//getSelected

  void removeNode(OrbNode o) {
    OrbNode test = front;
    if(test == o) {
      removeFront(); 
    } else {
      while(test != null) {
        if(o == test) {
          o.previous.next = o.next;
          if(o.next != null) {
            o.next.previous = o.previous;
          }
        }
        test = test.next;
      }
    }
  }
}//OrbList
