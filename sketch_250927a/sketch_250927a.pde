// Cosmic Particle Sculpture
// By ChatGPT for Martin ✦
//
// Controls: drag mouse to rotate, scroll/trackpad zoom
// Requires Processing (P3D)

int numParticles = 2000;
Particle[] particles;
float angleX = 0;
float angleY = 0;
float zoom = -600;

void setup() {
  size(800, 800, P3D);
  particles = new Particle[numParticles];
  for (int i = 0; i < numParticles; i++) {
    particles[i] = new Particle();
  }
  noStroke();
}

void draw() {
  background(10, 5, 20);
  lights();
  
  translate(width/2, height/2, zoom);
  rotateX(angleX);
  rotateY(angleY);

  for (Particle p : particles) {
    p.update();
    p.display();
  }
}

void mouseDragged() {
  angleY += (mouseX - pmouseX) * 0.01;
  angleX += (mouseY - pmouseY) * 0.01;
}

void mouseWheel(MouseEvent e) {
  zoom += e.getCount() * 20;
}

class Particle {
  PVector pos;
  PVector vel;
  float hue;
  float size;

  Particle() {
    pos = new PVector(random(-200, 200), random(-200, 200), random(-200, 200));
    vel = PVector.random3D().mult(0.3);
    hue = random(255);
    size = random(2, 6);
  }

  void update() {
    float n = noise(pos.x*0.005, pos.y*0.005, pos.z*0.005);
    PVector flow = new PVector(cos(TWO_PI*n), sin(TWO_PI*n), cos(TWO_PI*n*2));
    flow.mult(0.5);
    vel.add(flow);
    vel.limit(1.2);
    pos.add(vel);

    // bounce back inside cube
    if (abs(pos.x) > 300 || abs(pos.y) > 300 || abs(pos.z) > 300) {
      pos.mult(-0.9);
    }
  }

  void display() {
    pushMatrix();
    translate(pos.x, pos.y, pos.z);
    float c = (sin(frameCount*0.01 + hue) * 127 + 128);
    fill(c, 180, 255-c, 180);
    sphere(size);
    popMatrix();
  }
}
