void clearFramesFolder(String folderPath) {
  File folder = new File(folderPath);
  if (!folder.exists()) return;

  File[] files = folder.listFiles();
  if (files == null) return;

  for (File f : files) {
    if (f.isFile()) {
      f.delete();
    }
  }
}

void clearAmplitudesFile() {
  File f = new File(sketchPath("amplitudes.csv")); //Fil defineres
  if (f.exists()) { //Tjekker om filen eksisterer før den slettes. 
    f.delete(); //Fil slettes
  }
}
