class PerlinNoise{
  
  PerlinNoise(){
    
  }
  
  void display(){
    float x = random(0,width);
    ellipse(x,180,16,16);
  }
  
  void step(){
  }
  
  
}

PerlinNoise p;
void setup(){
  size(640, 360);
  p = new PerlinNoise();
  background(255);
}

float t = 0;
void draw(){
  //p.step();
  //p.display();
  float n = noise(t);
  float x = map(n, 0, 1, 0, width);
  ellipse(x, 180, 16, 16);
  println(n);
  t += 0.01;
}
