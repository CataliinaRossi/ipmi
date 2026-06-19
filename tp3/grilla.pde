  void dibujarGrilla(boolean esNegativo) {
    int tamCelda = 60;
    int radioCirculo = 9;
    int columnas = 7;
    int filas = 7;
  
    color colorFondo;
    color colorLinea;
    color colorCirculo; 
  
    if (esNegativo) {
      colorFondo   = color(255);
      colorLinea   = color(200);
      colorCirculo = color(0);
    } else {
      colorFondo   = color(0);
      colorLinea   = color(100);
      colorCirculo = color(255);
    }
  
    fill(colorFondo);
    noStroke();
    rect(400, 0, 400, 400);
  
    for (int fila = 0; fila < filas; fila++) {
      for (int col = 0; col < columnas; col++) {
  
        int x = 400 + col * tamCelda;
        int y = fila * tamCelda;
  
        fill(colorFondo);
        stroke(colorLinea);
      strokeWeight(12);
      rect(x, y, tamCelda, tamCelda);

      pushMatrix();
        translate(x, y);
        rotate(calcularAngulo(fila, col));
        fill(colorCirculo);
        noStroke();
        ellipse(0, 0, radioCirculo * 2, radioCirculo * 2);
    
      popMatrix();
    }
  }
}

float calcularAngulo(int fila, int col) {
  float angulo = map(dist(col, fila, 5, 5), 0, 7, 0, PI);
  return angulo;
}

void mousePressed() {
  negativo = !negativo;
}   

void keyPressed() {
  if (key == 'r' || key == 'R') {
    negativo = false;
  }
}
