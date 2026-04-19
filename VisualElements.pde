void bgPerlin(int t, color startcolor, color endcolor, int pixelW) {
    //to for-løkker tegner pixels i x- og y-retning.
    for(int x = 0; x < ceil(width/pixelW+1); x++) {
        for(int y = 0; y < ceil(height/pixelW+1); y++) {
            noStroke(); //Stilisering
            float n = noise(x*0.04,y*0.04,t*0.1); //Perlin noise værdien bestemmes. Den returnerer et tal mellem nul og et. Den afhænger af tid, som gør at baggrunden ændrer sig.
            color rgb = color(red(endcolor)-(red(endcolor)-red(startcolor))*amplitudes[t],green(endcolor)-(green(endcolor)-green(startcolor))*amplitudes[t], blue(endcolor)-(blue(endcolor)-blue(startcolor))*amplitudes[t]);
            //Farven af pixel bestemmes. Bemærk at den igen afhænger af amplituden.

            fill(n*red(rgb), n*green(rgb), n*blue(rgb)); //Perlin værdien ganges på rgb, så vi får en baggrund der flyder naturligt, og samtidigt afhænger af lydstyrken der bliver afspillet.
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