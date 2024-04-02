class OrbList {

  OrbNode front;

  OrbList() {
    front = null;
  }//constructor

  void addFront(OrbNode o) {
    o.next = front;
    front = o;
    if (front.next != null) {
      front.next.previous = o;
    }
  }//addFront

  void populate(int n) {
    if (front != null) {
      front.next = null;
    }
    for (int i = 0; i < n; i++) {
      int x = (i + 1)  * SPRING_LENGTH - SPRING_LENGTH / 2;
      int y = height / 2;
      if (i % 9 == 0) {
        addFront(new FixedOrb(x, y, int(random(MIN_SIZE, MAX_SIZE)), int(random(MIN_MASS, MAX_MASS))));
      } else {
        addFront(new OrbNode(x, y, int(random(MIN_SIZE, MAX_SIZE)), int(random(MIN_MASS, MAX_MASS))));
      }
    }
  }//populate

  void display() {
    OrbNode o = front;
    while (o.next.next != null) {
      o.display(true);
      o = o.next;
    }
    o.display(false);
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
    while (o != null) {
      o.applyForce(o.getGravity(other, gConstant));
      o = o.next;
    }
  }//applySprings

  void bounce() {
    OrbNode o = front;
    while (o != null) {
      o.bounce();
      o = o.next;
    }
  }

  void run() {
    OrbNode o = front;
    while (o != null) {
      if (!o.OrbNode) {
        o.acceleration.mult(0);
      } else {
        o.run();
      }
      o = o.next;
    }
  }//applySprings

  void removeFront() {
    if (front.next != null) {
      front.next.previous = null;
      front = front.next;
    }
  }//removeFront

  OrbNode getSelected(int x, int y) {
    OrbNode o = front;
    while (o != null) {
      if (o.isSelected(x, y)) {
        return o;
      }
      o = o.next;
    }
    return null;
  }//getSelected

  void removeNode(OrbNode o) {
    OrbNode test = front;
    if (test == o) {
      removeFront();
    } else {
      while (test != null) {
        if (o == test) {
          o.previous.next = o.next;
          if (o.next != null) {
            o.next.previous = o.previous;
          }
        }
        test = test.next;
      }
    }
  }

  void switchOrb(OrbNode swap) {
    OrbNode o = front;
    while (o != null) {
      if (o == swap) {
        swap.OrbNode = !swap.OrbNode;
        break;
      }
      o = o.next;
    }
  }
}//OrbList
