int numLines = 1000;
float[] x = new float[numLines];
float[] y = new float[numLines];
float[] z = new float[numLines];

void setup() {
  size(800, 800, P3D);
  background(0);
  stroke(255, 100);
  for (int i = 0; i < numLines; i++) {
    x[i] = random(width);
    y[i] = random(height);
    z[i] = random(-500, 500);
  }
}

void draw() {
  background(0);
  translate(width/2, height/2, -200);
  rotateY(frameCount * 0.01);
  rotateX(frameCount * 0.01);
  
  for (int i = 0; i < numLines; i++) {
    for (int j = i + 1; j < numLines; j++) {
      float d = dist(x[i], y[i], z[i], x[j], y[j], z[j]);
      if (d < 100) {
        strokeWeight(map(d, 0, 100, 2, 0));
        line(x[i], y[i], z[i], x[j], y[j], z[j]);
      }
    }
  }
}
