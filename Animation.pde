/*
WAVE VISUALIZERS:
    brickVisualizer(t, scaling, width, start color, end color)
    lineVisualizer(t,  scaling, width, stroke width)
    circleVisualizer(t, scaling, type)
      //type "a", "b" or "c"
*/ 

void drawAnimation(int t) {
  bgPerlin(t, rgb(112, 236, 255),rgb(186, 163, 255),25); //Baggrund
  
  stroke(0); strokeWeight(1); //Stilisering af cirkel visualisering i midten
  circleVisualizer(t,80,"a"); //Inderste cirkel i visualisering
  circleVisualizer(t,100,"b"); //Yderste cirkel i visualisering

  brickVisualizer(t,100,10,rgb(223, 255, 251),rgb(80, 93, 96)); //Primær visualisering af lydbølge

  textSize(42); textAlign(CENTER,CENTER); fill(255); //Stilisering af tekst
  text("En sang...",width/2,height*0.8); //Tekst
  
  /* RASMUS:
  bgPerlin(t, rgb(255,0,0), rgb(0,255,0), 40);

  rect(100,100,300,300);
  lineVisualizer(t,50, 3,3);
  */
  /*KRISTOFFER:
  bgPerlin(t,rgb(0,0,0), rgb(100,200,0), 4);
  brickVisualizer(t, 1000, 50, rgb(255,255,255), rgb(100,100,100));
  brickVisualizer(t, 200, 25, rgb(75, 140, 75), rgb(255, 129, 129));
  circleVisualizer(t, 150, "a");
  circleVisualizer(t, 25, "b");
  circleVisualizer(t, 400, "c");
  lineVisualizer(t, 70, 10, 10);
  text("Mange bølger", 50, 100);
  */
} 