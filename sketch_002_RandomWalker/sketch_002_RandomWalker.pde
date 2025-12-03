import java.util.*;
Random generatorX;


class Walker{
  int x;
  int y;
  
  Walker(){
    x = width/2;
    y = height/2;
  }
  
  void display(){
    stroke(0);
    point(x,y);
  }
  
  void step(){
    //float stepx = random(-1, 1);
    //float stepy = random(-1, 1);
    //x += stepx;
    //y += stepy;
    
    //float r = random(1);
    //if(r < 0.4){
    //  x++; 
    //}else if(r<0.6){
    //  x--;
    //}else if(r<0.8){
    //  y++; 
    //}else{
    //  y--;
    //}
    
    float num = (float) generatorX.nextGaussian();
    float r = random(0,1);
    
    if(mouseX < width/2){
       x-= num;
    }
    if(mouseX > width/2){
       x+= num;
    }
    if(mouseY < height/2){
      y-= num;
    }
    if(mouseY > height/2 ){
      y+= num;
    }
    
    if(r<0.5){
      
    }else{
      //x++;
    }
    
    
  }
    
}

Walker w;
void setup(){
  size(640, 360);
  w = new Walker();
  generatorX = new Random();
  background(255);
}


void draw(){
  w.step();
  w.display();
}
