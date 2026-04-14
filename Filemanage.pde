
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
  File f = new File(sketchPath("amplitudes.csv"));
  if (f.exists()) {
    f.delete();
  }
}
