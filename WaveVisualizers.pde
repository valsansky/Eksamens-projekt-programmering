/*
WAVE VISUALIZERS:
    brickVisualizer(t, scaling, width, start color, end color)
    lineVisualizer(t,  scaling, width, stroke width)
    circleVisualizer(t, scaling, type)
      //type "a", "b" or "c"
    
    ribbonVisualizer(t, scaling, thickness, start color, end color);
    radialWaveVisualizer(t, scaling, points, start color, end color);
    shardWaveVisualizer(t, scaling, spacing, start color, end color);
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

void ribbonVisualizer(int t, float scaling, int thickness, color startcolor, color endcolor) {
  int visiblePoints = 90;
  int start = max(0, t - visiblePoints);
  float centerY = height / 2.0;

  noFill();
  strokeWeight(thickness);
  beginShape();
  for (int point = start; point <= t; point++) {
    float progress = (point - start) / float(max(1, visiblePoints));
    float x = width * progress;
    float amplitude = waveAmplitudeAt(point);
    float y = centerY + sin(point * 0.16 + t * 0.035) * amplitude * scaling;
    y += sin(point * 0.045 - t * 0.018) * amplitude * scaling * 0.35;
    stroke(lerpColor(startcolor, endcolor, progress), 80 + 175 * progress);
    vertex(x, y);
  }
  endShape();
}

void radialWaveVisualizer(int t, float scaling, int points, color startcolor, color endcolor) {
  float centerX = width / 2.0;
  float centerY = height / 2.0;
  float baseRadius = min(width, height) * 0.2;
  int safePoints = max(12, points);

  noFill();
  strokeWeight(2);
  beginShape();
  for (int point = 0; point < safePoints; point++) {
    float angle = TWO_PI * point / safePoints;
    int historyPosition = t - point * 2;
    float amplitude = waveAmplitudeAt(historyPosition);
    float radius = baseRadius + amplitude * scaling;
    radius += sin(point * 0.7 + t * 0.025) * amplitude * scaling * 0.25;

    stroke(lerpColor(startcolor, endcolor, point / float(safePoints)), 180);
    vertex(centerX + cos(angle) * radius, centerY + sin(angle) * radius);
  }
  endShape(CLOSE);
}

void shardWaveVisualizer(int t, float scaling, int spacing, color startcolor, color endcolor) {
  int safeSpacing = max(2, spacing);
  int visibleBars = width / safeSpacing + 2;
  int start = max(0, t - visibleBars);

  noStroke();
  for (int point = start; point <= t; point++) {
    float progress = (point - start) / float(max(1, visibleBars));
    float amplitude = waveAmplitudeAt(point);
    float barHeight = amplitude * scaling;
    float x = width * progress;
    float direction = point % 2 == 0 ? -1 : 1;
    float lean = sin(point * 0.25 + t * 0.03) * safeSpacing * 0.7;

    fill(lerpColor(startcolor, endcolor, progress)/*, 80 + 170 * progress*/);
    beginShape();
    vertex(x, height / 2.0);
    vertex(x + direction * safeSpacing * 0.8 + lean, height / 2.0 - barHeight);
    vertex(x + safeSpacing, height / 2.0 - barHeight * 0.35);
    vertex(x + direction * safeSpacing * 0.5, height / 2.0);
    vertex(x + safeSpacing, height / 2.0 + barHeight * 0.35);
    vertex(x + direction * safeSpacing * 0.8 + lean, height / 2.0 + barHeight);
    endShape(CLOSE);
  }
}

float waveAmplitudeAt(int frame) {
  if (amplitudes == null || amplitudes.length == 0) {
    return 0;
  }

  int safeFrame = constrain(frame, 0, amplitudes.length - 1);
  return constrain(amplitudes[safeFrame], 0, 1);
}

color rgb(int r, int g, int b) {
  return color(r,g,b);
}