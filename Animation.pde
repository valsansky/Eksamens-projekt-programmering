/*
WAVE VISUALIZERS:
    brickVisualizer(t, scaling, width, start color, end color)
    lineVisualizer(t,  scaling, width, stroke width)
    circleVisualizer(t, scaling, type)
      //type "a", "b" or "c"
    ribbonVisualizer(t, scaling, thickness, start color, end color);
    radialWaveVisualizer(t, scaling, points, start color, end color);
    shardWaveVisualizer(t, scaling, spacing, start color, end color);



    ribbonVisualizer(t, 180, 4, #78D9FF, #FFFFFF);
    radialWaveVisualizer(t, 140, 80, #FF4FA3, #FFE066);
    shardWaveVisualizer(t, 160, 12, #36D1B4, #061A22);

      
    bgPerlin(t, bgStartColor, bgEndColor, int pixelW);
    bgCenter(t, bgStartColor, bgEndColor);
    bgFlowingLines(t, bgStartColor, bgEndColor, reactsToSound, seed, scale);
    bgRadialRings(t, bgStartColor, bgEndColor, reactsToSound, seed, scale);
    bgKaleidoscope(t, bgStartColor, bgEndColor, reactsToSound, seed, scale);
    bgOrbitStorm(t, bgStartColor, bgEndColor, reactsToSound, seed, scale);
    bgGlitchField(t, bgStartColor, bgEndColor, reactsToSound, seed, scale);
*/ 

void drawAnimation(int t) {
  /*background(51,39,54);
  
  int weight = 5;
  strokeWeight(weight); 
  for(int i = 0; i < 100; i++){
    stroke(0,0,0,255-i*2);
    line(0, height/2+i*weight, width, height/2+i*weight);
    line(0, height/2-i*weight, width, height/2-i*weight);
  }*/
  
  color bgStartColor = #78d9ff;
  color bgEndColor = #FFFFFF;
  bgKaleidoscope(t, #161515, #333333, false, 10124, 2);
  bgKaleidoscope(t, #889eff, #000000, false, 50, 2);
  bgKaleidoscope(t, #889eff, #000000, false, 1120, 2);
  bgKaleidoscope(t, bgStartColor, bgEndColor, false, 20, 1);
  bgKaleidoscope(t, bgStartColor, bgEndColor, false, 100, 0.5);
  bgKaleidoscope(t, #000000, #000000, false, 1000, 0.4);
  //bgGlitchField(t, bgStartColor, bgEndColor, false, backgroundSeed + 11, 1.0);
  //bgGlitchField(t, #000000, #FFFFFF, false, backgroundSeed + 29, 0.55);
  //bgGlitchField(t, #2200ff, #45b4a9, false, backgroundSeed + 50, 2);
  gradient("reel", #000000);
  brickVisualizer(t, 60, 8, #313339, #5e719a);
  //shardWaveVisualizer(t, 80, 12, #111212, #061A22);
  
  //image(img,0,height/2-width/2,width,width);

  //brickVisualizer(t, 50, 4, #B0FFF4, #5dc999);
} //222, 169, 250
