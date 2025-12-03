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
    
    
    float r = random(0,1);
    
    if(r<0.5){
      if(mouseX < width/2){
         x--;
      }
      if(mouseX > width/2){
         x++;
      }
      if(mouseY < height/2){
        y--;
      }
      if(mouseY > height/2 ){
        y++;
      }
    }else{
      //x++;
    }
    
    
  }
    
}

Walker w;
void setup(){
  size(640, 360);
  w = new Walker();
  background(255);
}


void draw(){
  w.step();
  w.display();
}
