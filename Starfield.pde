Particle[] particles = new Particle[100];
void setup()
{
  size(800,600);
  for(int i = 0; i < particles.length; i++)
  {
    particles[i] = new Particle();}
    particles[0] = new OddballParticle();}
void draw(){
  background(0);
  for(int i = 0; i < particles.length; i++){
    particles[i].move();
    particles[i].show();}
}
class Particle{
  double x,y;
  color c;
  double angle, speed;
  Particle(){
    reset();}
  void reset(){
    x = width/2;
    y = height/2;
    c = color(random(255),random(255),random(255));
    angle = random(TWO_PI);
    speed = random(2,7);
  }
  void move()
  {
    x += Math.cos(angle) * speed;
    y += Math.sin(angle) * speed;
   
  if(x<0 || x>width || y<0 ||y>height){
    reset();}
  }
  
  void show(){
    noStroke();
    fill(c);
    ellipse((float)x, (float)y, 5, 5);}
}

class OddballParticle extends Particle 
{
  OddballParticle(){
    super();}
    void show(){
      fill(255,0,255);
      stroke(255);
      strokeWeight(2);
      ellipse((float)x, (float)y, 15, 15);
    }
}
