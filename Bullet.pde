class Bullet extends Floater{
  Bullet(Spaceship theShip){
    myCenterX = theShip.getX();
    myCenterY = theShip.getY();
    myXspeed = theShip.getXspeed();
    myYspeed = theShip.getYspeed();
    myPointDirection = theShip.getPointDirection();
    accelerate(6.0);
  }
public void show(){
  fill(255);
  ellipse((float)myCenterX,(float)myCenterY,5,5);
}
 public float getX(){
  return (float)myCenterX;
}
    public float getY(){
  return (float)myCenterY;
    }
}
    
