import processing.sound.*;
import ddf.minim.analysis.*;

int FPS = 48;
int totalFrames = 0;
int currentFrame = 0;
boolean rendering = false;

//String audioPath/* = "C:/Users/valde/Desktop/Programmering/.PROCESSING/Eksamensprojekt/VisualizerEngine/beat.wav"*/;
String audioPath;

//SoundFile beat;

String format = "reel";

void settings() {
  if (format.equals("reel")) {
    size(1060/2, 1920/2, P2D);
  } else if (format.equals("post")) {
    size(1060, 1060, P2D);
  } else if (format.equals("video")) {
    size(1920, 1060, P2D);
  }
}

PImage img;
int backgroundSeed = 0;

void setup() {
  backgroundSeed = int(random(1000000));
  img = loadImage("image.jpg");
  
  audioPath = sketchPath("beat.wav");
  frameRate(FPS);

  if(audioPath == null) { initAudio(true); }
  else if(audioPath != null ) { initAudio(false);/*loadAmplitudes("amplitudes.csv"); totalFrames = amplitudes.length;*/ }
}

void draw() {
  background(240);
  if(rendering != true) {
    drawAnimation(currentFrame); //Display animation
    
    if(currentFrame < totalFrames-1) {
      currentFrame++; 
    } else { currentFrame = 0; } //restart animationen, når den er ovre (currentFrame > totalFrames)

  } else if(rendering == true) { render(); currentFrame++; } //Hvis den programmet sættes til at render, kør render() funktion.
}

void keyPressed() {
  if(key == 'e') {
    currentFrame = 0;
    selectInput("Select beat", "audioSelected");
  }
  if(key == 'r') {
    if(totalFrames != 0) {
      //ca. 8 frames pr sek
      clearFramesFolder(
        sketchPath("frames")
      );
      
      int ETA = totalFrames/8;
      int ETA_m = floor(ETA/60);
      int ETA_s = ETA-ETA_m*60;
      
      print("Rendering ", totalFrames, " frames. ETA: ", ETA_m, "m", ETA_s, "s");

      currentFrame = 0;
      rendering = true;
    } else { print("Audio not loaded"); }
  }
  if(key == 's') { //Debugging. Kan bruges til illustrationer i rapport.
    saveFrame("Screenshot from Processing.jpg");
  }
}

void audioSelected(File selection) {
  if (selection == null) { return; }
    
  audioPath = selection.getAbsolutePath();

  if(audioPath != null) initAudio(true);
}

//v. ny lyd:
void initAudio(boolean newFile) {
  if(newFile) clearAmplitudesFile(); //Fjern gamle amplituder
  
  //beat = new SoundFile(this, audioPath); //Lav en lydfil på baggrund af den uploadede lydfils foldersti
  
  
  //Python script køres for at analysere lyden:
        String outputFile = sketchPath("amplitudes.csv");

        if(newFile) {
          String[] cmd = {
            "/Library/Frameworks/Python.framework/Versions/3.14/bin/python3",
            sketchPath("analyze_audio.py"),
            audioPath,
            str(FPS),
            outputFile
          };
          
          exec(cmd);
        }

        while (!new File(outputFile).exists()) {
          delay(50);
        }
  //Python skaber en fil amplitudes.csv der indeholder lydfilens amplitude punkter.
 
  loadAmplitudes(outputFile); //Skaber et array med punkterne fra .csv filen
  totalFrames = amplitudes.length; //totalFrames defineres.
}

//d fint

float[] amplitudes;

void loadAmplitudes(String path) {
  String[] lines = loadStrings(path); //Laver array med Amplitudepunkter gemt som strings, fra .csv fil
  amplitudes = new float[lines.length]; //Array der kommer til at holde på float amplitudepunkter

  for (int i = 0; i < lines.length; i++) {
    amplitudes[i] = float(lines[i]); //String fra "lines" ændres til float og pushes til "amplitudes"
  }

  println("Loaded " + amplitudes.length + " amplitude frames"); //Konsol/debugging
}

void render() {
  if(rendering == true) {
    if(currentFrame < totalFrames) { //Render indtil alle frames er gemt
      drawAnimation(currentFrame); //Tegn animation
      saveFrame("frames/" + nf(currentFrame, 5) + ".jpg"); //Gem aktuelt frame. Bemærk at jeg har ændret fra et 4-cifret tal, til et 5-cifret tal. Dette tillader videoerne at blive endnu længere.
      
    } else if(currentFrame >= totalFrames){ //Når alle frames er gemt:
      finishRender(); //Omdan frames til video
      noLoop(); //luk program.
    }
  }
}

void finishRender() {
  println("Encoding video..."); //Konsol/debugging
  
  //Herunder ses den kommando der skal køres i cmd. Størrelserne er som beskrevet i afsnit om FFmpeg.
  String[] cmd = {
    "/opt/homebrew/bin/ffmpeg",
    "-y",
    "-r", str(FPS),
    "-i", sketchPath("frames/%05d.jpg"),
    "-i", audioPath,
    sketchPath("final_video.mp4")
  };

  exec(cmd); //Kommando køres
  exit(); //Afslut programmet.
}///opt/homebrew/bin/ffmpeg -y -r 48 -i /Users/valdemarskytte/Documents/Processing/VisualizerEngine/frames/%05d.jpg -i 
