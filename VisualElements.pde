void bgPerlin(int t, color startcolor, color endcolor, int pixelW) {
    //to for-løkker tegner pixels i x- og y-retning.
    for(int x = 0; x < ceil(width/pixelW+1); x++) {
        for(int y = 0; y < ceil(height/pixelW+1); y++) {
            noStroke(); //Stilisering
            float n = noise(x*0.04,y*0.04,t*0.1); //Perlin noise værdien bestemmes. Den returnerer et tal mellem nul og et. Den afhænger af tid, som gør at baggrunden ændrer sig.
            color rgb = color(red(endcolor)-(red(endcolor)-red(startcolor))*amplitudes[t]*n,green(endcolor)-(green(endcolor)-green(startcolor))*amplitudes[t]*n, blue(endcolor)-(blue(endcolor)-blue(startcolor))*amplitudes[t]*n);
            //Farven af pixel bestemmes. Bemærk at den igen afhænger af amplituden.

            fill(red(rgb), green(rgb), blue(rgb)); //Perlin værdien ganges på rgb, så vi får en baggrund der flyder naturligt, og samtidigt afhænger af lydstyrken der bliver afspillet.
            rect(x*pixelW,y*pixelW, pixelW, pixelW); //Aktuel firkant tegnes
        }
    }
}

void bgCenter(int t, color startcolor, color endcolor) {
    for(int i = 0; i < height/2; i++) {
        float gradientPower = i/(height/2.0);

        color rgb = color(red(endcolor)-(red(endcolor)-red(startcolor))*(amplitudes[t]*gradientPower),green(endcolor)-(green(endcolor)-green(startcolor))*(amplitudes[t]*gradientPower), blue(endcolor)-(blue(endcolor)-blue(startcolor))*(amplitudes[t]*gradientPower));

        stroke(red(rgb), green(rgb), blue(rgb));

        line(0,height/2+i,width, height/2+i);
        line(0,height/2-i,width, height/2-i);
    }
}

float backgroundAmplitude(int t, boolean reactsToSound) {
    if (!reactsToSound || amplitudes == null || amplitudes.length == 0) {
      return 0;
    }

    return constrain(amplitudes[constrain(t, 0, amplitudes.length - 1)], 0, 1);
}

void bgFlowingLines(int t, color startcolor, color endcolor, boolean reactsToSound) {
  bgFlowingLines(t, startcolor, endcolor, reactsToSound, 0, 1.0);
}

void bgFlowingLines(int t, color startcolor, color endcolor, boolean reactsToSound, int variationSeed, float scale) {
    float amplitude = backgroundAmplitude(t, reactsToSound);
  float variation = noise(variationSeed * 0.013, 2.4);
  float speed = (0.012 + variation * 0.018) + amplitude * (0.035 + variation * 0.045);
  float lineHeight = max(12, height / (22.0 + variation * 22.0)) * scale;
  float waveFrequency = 0.012 + variation * 0.018;
  float rowSpacing = 0.4 + variation * 0.7;

    noFill();
    strokeWeight(2);

    for (int row = -2; row < height / lineHeight + 2; row++) {
      float y = row * lineHeight;
      float phase = t * speed + row * rowSpacing;
      float rowAmplitude = lineHeight * (0.5 + variation * 1.2 + amplitude * (1.5 + variation * 2.5));
      stroke(lerpColor(startcolor, endcolor, 0.15 + 0.75 * noise(row * 0.2, variationSeed)), 150);

      beginShape();
      for (int x = -20; x <= width + 20; x += 20) {
          float wave = sin(x * waveFrequency + phase) * rowAmplitude;
          wave += sin(x * (waveFrequency * 2.1) - phase * (1.1 + variation)) * rowAmplitude * (0.2 + variation * 0.35);
        vertex(x, y + wave);
      }
      endShape();
    }
}

void bgRadialRings(int t, color startcolor, color endcolor, boolean reactsToSound) {
  bgRadialRings(t, startcolor, endcolor, reactsToSound, 0, 1.0);
}

void bgRadialRings(int t, color startcolor, color endcolor, boolean reactsToSound, int variationSeed, float scale) {
    float amplitude = backgroundAmplitude(t, reactsToSound);
  float variation = noise(variationSeed * 0.017, 5.8);
  float pulse = 1 + amplitude * (0.35 + variation * 0.7);
    float centerX = width / 2.0;
    float centerY = height / 2.0;
    float maxRadius = dist(0, 0, centerX, centerY) * (0.9 + variation * 0.55) * scale;

    noFill();
    strokeWeight(3);

    int ringCount = 12 + int(variation * 16);
    for (int ring = 0; ring < ringCount; ring++) {
      float offset = (t * (0.7 + variation * 1.8 + amplitude * (1.5 + variation * 3.5)) + ring * (25 + variation * 45)) % maxRadius;
      float radius = (offset + max(30, 55 * scale)) * pulse;
        float fade = 1 - constrain(radius / (maxRadius * 1.2), 0, 1);
      stroke(lerpColor(startcolor, endcolor, ring / float(ringCount)), 180 * fade);
        ellipse(centerX, centerY, radius * 2, radius * 2);
    }
}

  void bgKaleidoscope(int t, color startcolor, color endcolor, boolean reactsToSound) {
    bgKaleidoscope(t, startcolor, endcolor, reactsToSound, 0, 1.0);
  }

  void bgKaleidoscope(int t, color startcolor, color endcolor, boolean reactsToSound, int variationSeed, float scale) {
    float amplitude = backgroundAmplitude(t, reactsToSound);
    float variation = noise(variationSeed * 0.011, 8.1);
    float centerX = width / 2.0;
    float centerY = height / 2.0;
    int segments = 6 + int(variation * 14);
    float segmentAngle = TWO_PI / segments;
    float rotation = t * (0.003 + variation * 0.009) + amplitude * (0.1 + variation * 0.3);
    float radius = dist(0, 0, centerX, centerY) * (0.7 + variation * 0.45 + amplitude * 0.5) * scale;

    noStroke();
    pushMatrix();
    translate(centerX, centerY);
    rotate(rotation);

    for (int segment = 0; segment < segments; segment++) {
      pushMatrix();
      rotate(segment * segmentAngle);
      fill(lerpColor(startcolor, endcolor, noise(segment * 0.31, variationSeed)), 120);

      beginShape();
      vertex(0, 0);
      for (int point = 0; point <= 7; point++) {
        float distance = radius * point / 7.0;
            float angle = segmentAngle * (0.3 + variation * 0.5) * sin(point * (0.6 + variation) + t * (0.015 + variation * 0.025));
            float pulse = 1 + amplitude * (0.2 + variation * 0.5) * sin(point + t * (0.04 + variation * 0.08));
        vertex(cos(angle) * distance * pulse, sin(angle) * distance * pulse);
      }
      endShape(CLOSE);
      popMatrix();
    }
    popMatrix();
  }

  void bgOrbitStorm(int t, color startcolor, color endcolor, boolean reactsToSound) {
    bgOrbitStorm(t, startcolor, endcolor, reactsToSound, 0, 1.0);
  }

  void bgOrbitStorm(int t, color startcolor, color endcolor, boolean reactsToSound, int variationSeed, float scale) {
    float amplitude = backgroundAmplitude(t, reactsToSound);
    float variation = noise(variationSeed * 0.019, 11.7);
    float centerX = width / 2.0;
    float centerY = height / 2.0;
    int orbiters = 45 + int(variation * 100);

    noFill();
    strokeWeight(2);

    for (int particle = 0; particle < orbiters; particle++) {
      float progress = particle / float(orbiters);
      float angle = progress * TWO_PI + t * (0.004 + variation * 0.012 + progress * 0.018);
      float orbit = 20 + progress * min(width, height) * (0.5 + variation * 0.45) * scale;
      orbit += sin(t * (0.012 + variation * 0.02) + particle * (1.1 + variation * 2.0)) * (8 + amplitude * (35 + variation * 80));
      float x = centerX + cos(angle) * orbit;
      float y = centerY + sin(angle * (1.1 + variation * 0.8)) * orbit * (0.5 + variation * 0.45);
      float size = (1 + progress * (4 + variation * 9) + amplitude * (6 + variation * 14)) * scale;

      stroke(lerpColor(startcolor, endcolor, progress), 80 + 150 * progress);
      ellipse(x, y, size, size);
      line(centerX, centerY, x, y);
    }
  }

  void bgGlitchField(int t, color startcolor, color endcolor, boolean reactsToSound) {
    bgGlitchField(t, startcolor, endcolor, reactsToSound, 0, 1.0);
  }

  void bgGlitchField(int t, color startcolor, color endcolor, boolean reactsToSound, int variationSeed, float scale) {
    float amplitude = backgroundAmplitude(t, reactsToSound);
    float variation = noise(variationSeed * 0.023, 15.2);
    float cellSize = max(16, min(width, height) / (7.0 + variation * 14.0)) * scale;
    float jitter = (4 + variation * 24) * scale + amplitude * (25 + variation * 60);
    int columns = ceil(width / cellSize) + 1;
    int rows = ceil(height / cellSize) + 1;

    noStroke();
    for (int row = -1; row < rows; row++) {
      for (int column = -1; column < columns; column++) {
        float seed = row * 17.31 + column * 31.77 + variationSeed * 0.37;
        float x = column * cellSize + sin(t * (0.018 + variation * 0.03) + seed) * jitter;
        float y = row * cellSize + cos(t * (0.016 + variation * 0.025) + seed) * jitter;
        float widthJitter = cellSize * (0.35 + (0.45 + variation * 0.5) * noise(seed, t * (0.008 + variation * 0.01)));
        float heightJitter = cellSize * (0.35 + (0.45 + variation * 0.5) * noise(seed + 9.2, t * (0.008 + variation * 0.01)));
        float skew = sin(t * (0.03 + variation * 0.045) + seed) * cellSize * (0.15 + variation * 0.45);
        float colorPosition = noise(seed + 3.4, t * (0.006 + variation * 0.012));

        fill(lerpColor(startcolor, endcolor, colorPosition), 90 + amplitude * 120);
        beginShape();
        vertex(x + skew, y);
        vertex(x + widthJitter, y - skew);
        vertex(x + widthJitter - skew, y + heightJitter);
        vertex(x, y + heightJitter + skew);
        endShape(CLOSE);
      }
    }
  }

void gradient(String type, color Color) {
    /*GRADIENT FOR REEL*/
  int weight = 5;
  strokeWeight(5);

  if(type == "reel") {
     for(int i = 0; i < 100; i++){
      stroke(Color,255-i*2);
      line(0, height/2+i*weight, width, height/2+i*weight);
      line(0, height/2-i*weight, width, height/2-i*weight);
     }
  } else if(type == "video") {
    for(int i = 0; i < 100; i++){
      stroke(Color,255-i*2);
      line(width*0.75+i*weight, 0, width*0.75+i*weight, height);
      line(width*0.25-i*weight, 0, width*0.25-i*weight, height);
    }
  }

}
