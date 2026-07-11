// Catalina Rossi TP3 [recuperatorio] comision 4
// 45.913.062
// https://youtu.be/wvB0cEPz8do
PImage img;
boolean negativo = false;
float tiempo = 0;
color colorCuadrado;
int tiempoInicio = 0;

void setup() {
  size(800, 400);
  img = loadImage("data/06.jpeg");
  colorCuadrado = color(0);
}

void draw() {
  background(0);
  image(img, 0, 0, 400, 400);
  tiempo = (millis() - tiempoInicio) * 0.0002;
  grilla(negativo);
}

void grilla(boolean esNegativo) {
  int tamCelda = 60;
  int radioCirculo = 9;
  int columnas = 7;
  int filas = 7;

  color colorFondo;

  if (esNegativo) {
    colorFondo = color(255);
  } else {
    colorFondo = color(0);
  }

  fill(colorFondo);
  noStroke();
  rect(400, 0, 400, 400);

  for (int fila = 0; fila < filas; fila++) {
    for (int col = 0; col < columnas; col++) {

      int x = 400 + col * tamCelda;
      int y = fila * tamCelda;

      float opacidad = map(angulo(fila, col), 0, PI, 50, 255);  

      pushMatrix();
        translate(x + tamCelda/2, y + tamCelda/2);
        rotate(tiempo);
        fill(red(colorCuadrado), green(colorCuadrado), blue(colorCuadrado), opacidad);
        stroke(150);
        strokeWeight(14);
        rectMode(CENTER);
        rect(0, 0, tamCelda, tamCelda);
        rectMode(CORNER);
      popMatrix();

      fill(255);
      noStroke();
      ellipse(x, y, radioCirculo * 2, radioCirculo * 2);
    }
  }
}

float angulo(int fila, int col) {
  float a = map(dist(col, fila, 5, 5), 0, 7, 0, PI);
  return a;
}

void mousePressed() {
  negativo = !negativo;
  float r = random(3);
  if (r < 1) {
    colorCuadrado = color(random(255), 0, 0);
  } else if (r < 2) {
    colorCuadrado = color(0, random(255), 0);
  } else {
    colorCuadrado = color(0, 0, random(255));
  }
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    negativo = false;
    tiempoInicio = millis();
    colorCuadrado = color(0);
  }
}
