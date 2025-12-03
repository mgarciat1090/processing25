int[] stuff = new int[5];

stuff[0] = 1;
stuff[1] = 1;
stuff[2] = 2;
stuff[3] = 3;
stuff[4] = 3;

int index = int(random(stuff.length));

float prob = 0.10;
float r = random(1);

if(r < prob){
  // try again 
}


float num = random(1);

if(num < 0.6){
  println("Outcome A");
}else if(num < 0.7){
  println("Outcome B");
}else{
  println("Outcome C");
}


if(width/2 > mouseX){
   x++;
}
if(width/2 < mouseX){
   x--;
}
if(height/2 < mouseY){
  y--;
}
if(height/2 > mouseY){
  y++;
}