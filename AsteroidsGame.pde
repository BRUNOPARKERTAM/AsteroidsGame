Spaceship bruno;
ArrayList<Bullet> pew = new ArrayList <Bullet>();
ArrayList<Asteroid> huck = new ArrayList <Asteroid>();
Star[] stars = new Star[100];
public void setup() 
{
  size(500, 500);
  for (int i = 0; i < 5; i++)
  huck.add(new Asteroid());
  bruno = new Spaceship();
  for (int i = 0; i < stars.length; i++) {
    stars[i] = new Star();
  }
}
public void draw() 
{
  background(0);
  for (int i = 0; i < stars.length; i++) {
    stars[i].show();
  }
  bruno.move();
  bruno.show();
  for (int i = 0; i < pew.size(); i++){
  pew.get(i).move();
  pew.get(i).show();
  }
 for (int i = 0; i < huck.size(); i++)
 {
   boolean hit = false;
   for (int j = 0; j < pew.size(); j++){
     float bd = dist(huck.get(i).getX(), huck.get(i).getY(), pew.get(j).getX(), pew.get(j).getY());
   if (bd <20){
   pew.remove(j);
   huck.remove(i);
   hit = true;
   break;
   }
 }
 if(hit){
   i--;
 }
 else 
 {
     float d = dist(huck.get(i).getX(), huck.get(i).getY(), bruno.getX(), bruno.getY());
   if (d < 20){
   huck.remove(i);
   i--;
   }
   else{
  huck.get(i).move();
  huck.get(i).show();
   }
   }
}
}
public void keyPressed()
{
  if (key == 'a') {
    bruno.turn(-10);
  }
  if (key == 'd') {
    bruno.turn(10);
  }
  if (key == 'w') {
    bruno.accelerate(0.5);
  }
  if (key == 'h') {
    bruno.hyperspace();
  }
  if( key == ' ') {
    pew.add(new Bullet(bruno));
  }
}
