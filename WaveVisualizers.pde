/*
WAVE VISUALIZERS:
    brickVisualizer(t, scaling, width, start color, end color)
    lineVisualizer(t,  scaling, width, stroke width)
    circleVisualizer(t, scaling, type)
      //type "a", "b" or "c"
*/

void brickVisualizer(int t, int scaling, int w, color startcolor, color endcolor) { //Start parametre sendes med
  noStroke(); //Stilisering

  int visibleBars = width/w; //Varibel holder styr på hvor mange bars skal tegnes i hvert frame.
  int start = max(0, t - visibleBars); //Ved hvilken bar starter animationen?

  for(int i = start; i < t; i++) { //Alle bars tegnes
    float barHeight = amplitudes[i] * scaling; //Højden af bars udregnes
    float x = width - t * w + i * w; //x-værdi for den bar der tegnes

    color rgb = color(red(endcolor)-(red(endcolor)-red(startcolor))*amplitudes[i],green(endcolor)-(green(endcolor)-green(startcolor))*amplitudes[i], blue(endcolor)-(blue(endcolor)-blue(startcolor))*amplitudes[i]);
    //Farven beregnes på baggrund af start farven, slut farven og amplituden.

    strokeWeight(1); //Stilisering
    fill(rgb); stroke(rgb); //Farve sættes til den individuelle bar
    rect(x, height/2-barHeight, w, barHeight*2); //Bar tegnes
   }
} 

void lineVisualizer(int t, int scaling, int w, int strokeW) {
  int visibleBars = width/w;
  int start = max(0, t - visibleBars);

  for(int i = start; i < t; i++) {
    float x = width - t * w + i * w;
    
    if (x >= 0 && x <= width - w) {
      strokeWeight(strokeW);
      stroke(0);
      if(i > 0) {
        if(i%2==0) {
          line(x,height/2-amplitudes[i-1]*scaling,x+w,height/2+amplitudes[i]*scaling);
        } else {
          line(x,height/2+amplitudes[i-1]*scaling,x+w,height/2-amplitudes[i]*scaling);
        }
      } else {
        line(x,height/2,x+w,height/2+amplitudes[i]*scaling);
      }   
    }
   }
}

void circleVisualizer(int t, int scaling, String type) { 
  strokeWeight(2);
  noFill(); 

  if(type=="a") { //hele cirkel bevæger sig
    beginShape();
    for(int i = 0; i < 100; i++) {
      float deg = 2*PI/100*i;
      vertex(width/2+cos(deg)*scaling*amplitudes[t],height/2+sin(deg)*scaling*amplitudes[t]);
    }
    endShape(CLOSE);
  } if(type=="b") { //
    beginShape();
    for(int d = 0; d < 100; d++) {
      float deg = 2*PI-2*PI/100*d;
      float x = width/2+cos(deg)*scaling;
      float y = height/2+sin(deg)*scaling;

      if(d+t < amplitudes.length && d<t) {
        vertex(width/2+cos(deg)*scaling*(1+amplitudes[t-d]/4),height/2+sin(deg)*scaling*(1+amplitudes[t-d]/4));
      } else {
        vertex(x,y);
      }
    }
    endShape(CLOSE);
  } if(type=="c") { // 3d inside ish
    beginShape();
    for(int d = 0; d < 100; d++) {
      float deg = 2*PI-2*PI/100*d;
      float x = width/2+cos(deg)*scaling;
      float y = height/2+sin(deg)*scaling;

      if(d+t < amplitudes.length && d<t) {
        line(x*(1+amplitudes[t-d]/8),y*(1+amplitudes[t-d]/8), width/2+cos(deg)*scaling,height/2+sin(deg)*scaling);

        //vertex(x*(1+amplitudes[t-d]/8),y*(1+amplitudes[t-d]/8));
      } else {
        //vertex(x,y);
      }
    }
    endShape(CLOSE);
  }
}

color rgb(int r, int g, int b) {
  return color(r,g,b);
}