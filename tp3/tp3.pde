// https://youtu.be/VAY6dIV1hxY
// Catalina Rossi TP3 comision 4 
//45.913.062



PImage img;
boolean negativo = false;

void setup() {
  size(800, 400);
  img = loadImage("data/06.jpeg");
}

void draw() {
  background(0);
  image(img, 0, 0, 400, 400);
  dibujarGrilla(negativo);
}
