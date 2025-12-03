
import java.util.*;
//import java.Math;
import static processing.core.PApplet.*;


Random generatorX;
Random generatorY;

void setup(){
  size(640,360);
  generatorX = new Random();
  generatorY = new Random();
 
}

void draw(){
  float num = (float) generatorX.nextGaussian();
  float num2 = (float) generatorY.nextGaussian();
  
  float sd = 30;
  float mean = 180;
  
  float x = sd * num + mean;
  float x2 = sd * num2 + mean;
  
  float centerX = width / 2;
  float centerY = height / 2;
  float r = 100;
  
  //float hypo = sqrt(pow(,2));
  
  noStroke();
  fill(255,10);
  float toRad;
  for(int i = 0; i < 360; i++){
    toRad = radians(x);
    for(int j = 0; j < x2; j++){
      ellipse(centerX + sin(toRad)*r , centerY + cos(toRad)*x2, 10, 10);  
    }
      
  }
  
  
  
  fill(255,10);
  ellipse(320, x, 16, 16);
}
