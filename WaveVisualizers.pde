/*
WAVE VISUALIZERS:
    brickVisualizer
*/

void brickVisualizer(int t, int scaling, int w, color startcolor, color endcolor) {
  noStroke();

  int visibleBars = width/w;
  int start = max(0, t - visibleBars);
  for(int i = start; i < t; i++) {
    float barHeight = amplitudes[i] * scaling;
    float x = width - t * w + i * w;

    if (x >= 0 && x <= width - w) {
      color rgb = color(red(endcolor)-(red(endcolor)-red(startcolor))*amplitudes[i],green(endcolor)-(green(endcolor)-green(startcolor))*amplitudes[i], blue(endcolor)-(blue(endcolor)-blue(startcolor))*amplitudes[i]);

      strokeWeight(1);
      fill(rgb); stroke(rgb);
      rect(x, height/2-barHeight, w, barHeight*2);
    }
   }
}

void lineVisualizer(int t, int scaling, int w, int strokeW) {
  int visibleBars = width/w;
  int start = max(0, t - visibleBars);

  float oldAmplitude = amplitudes[0];
  for(int i = start; i < t; i++) {
    float x = width - t * w + i * w;

    if (x >= 0 && x <= width - w) {
      strokeWeight(strokeW);
      stroke(0);
      line(x,height/2+oldAmplitude*scaling,x+w,height/2+amplitudes[i]*scaling);
    }

    oldAmplitude = -amplitudes[i];
   }
}

color rgb(int r, int g, int b) {
  return color(r,g,b);
}