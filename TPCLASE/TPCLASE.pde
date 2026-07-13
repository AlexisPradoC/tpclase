Pelota[] pelotas;
int cantidadPelotas = 10;
float radioCirculo;

void setup() {
  size(800, 600);
  radioCirculo = width / 4;
  
  pelotas = new Pelota[cantidadPelotas];
  for (int i = 0; i < pelotas.length; i++) {
    pelotas[i] = new Pelota();
  }
}

void draw() {
  background(0);
  
  noFill();
  stroke(200);
  strokeWeight(2);
  circle(width/2, height/2, width/2);
  
  for (int i = 0; i < pelotas.length; i++) {
    pelotas[i].actualizar();
    pelotas[i].dibujar();
  }
}

class Pelota {
  float x, y;
  float vx, vy;
  Pelota() {
    x = random(width);
    y = random(height);
    vx = random(3, 3);
    vy = random(3, 3);
  }
  
  void actualizar() {
    x += vx;
    y += vy;
    
    if (x < 0 || x > width) {
      vx *= -1;
    }
    if (y < 0 || y > height) {
      vy *= -1;
    }
  }
  
  void dibujar() {
    float d = dist(x, y, width/2, height/2);
    
    if (d < radioCirculo) {
      fill(255);
      noStroke();
      circle(x, y, 20);
    }
  }
}
