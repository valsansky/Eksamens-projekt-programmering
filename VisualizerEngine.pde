import processing.sound.*;
import ddf.minim.analysis.*;

int FPS = 48;
int totalFrames = 0;
int currentFrame = 0;
boolean rendering = false;

String audioPath = "C:/Users/valde/Desktop/Programmering/.PROCESSING/Eksamensprojekt/VisualizerEngine_eksamen/VisualizerEngine/beat.wav";

SoundFile beat;

String format = "reel";

void settings() {
  if (format.equals("reel")) {
    size(1060/2, 1920/2, P2D);
  } else if (format.equals("post")) {
    size(1060, 1060, P2D);
  }
}

void setup() {
  frameRate(FPS);

  if(audioPath == null) { initAudio(true); }
  else if(audioPath != null ) { initAudio(false);/*loadAmplitudes("amplitudes.csv"); totalFrames = amplitudes.length;*/ }
}

void draw() {
  background(240);
  if(rendering != true) {
    drawAnimation(currentFrame);
    
    if(currentFrame < totalFrames-1) {
      currentFrame++;
    } else { currentFrame = 0; }

  } else if(rendering == true) { render(); currentFrame++; }
}

void keyPressed() {
  if(key == 'e') {
    selectInput("Select beat", "audioSelected");
  }
  if(key == 'r') {
    if(totalFrames != 0) {
      //ca. 8 frames pr sek
      clearFramesFolder(
        "C:/Users/valde/Desktop/Programmering/.PROCESSING/Beat_visualizer/VisualizerEngine/frames"
      );
      
      int ETA = totalFrames/8;
      int ETA_m = floor(ETA/60);
      int ETA_s = ETA-ETA_m*60;
      
      print("Rendering ", totalFrames, " frames. ETA: ", ETA_m, "m", ETA_s, "s");

      currentFrame = 0;
      rendering = true;
    } else { print("Audio not loaded"); }
  }
  if(key == 's') {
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
  if(newFile) clearAmplitudesFile();
  
  beat = new SoundFile(this, audioPath);
  totalFrames = ceil(beat.duration()*FPS);

  String outputFile = sketchPath("amplitudes.csv");

  if(newFile) {
    String[] cmd = {
      "python",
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
  
  loadAmplitudes(outputFile);
}

//d fint

float[] amplitudes;

void loadAmplitudes(String path) {
  String[] lines = loadStrings(path);
  amplitudes = new float[lines.length];

  for (int i = 0; i < lines.length; i++) {
    amplitudes[i] = float(lines[i]);
  }

  println("Loaded " + amplitudes.length + " amplitude frames");
}

void render() {
  if(rendering != true) {
    
  } else if(rendering == true) {
    if(currentFrame < totalFrames) { 
      drawAnimation(currentFrame);
      saveFrame("frames/" + nf(currentFrame, 5) + ".jpg");
      
    } else if(currentFrame >= totalFrames){ 
      finishRender(); 
      noLoop(); 
    }
  }
}

void finishRender() {
  println("Encoding video...");

  String[] cmd = {
    "ffmpeg",
    "-y",
    "-r", str(FPS),
    "-i", "C:/Users/valde/Desktop/Programmering/.PROCESSING/Eksamensprojekt/VisualizerEngine_eksamen/VisualizerEngine/frames/%05d.jpg",
    "-i", audioPath,
    //"-q:v", "2",
    "C:/Users/valde/Desktop/final_video.mp4"
  };

  exec(cmd);
  exit();
}