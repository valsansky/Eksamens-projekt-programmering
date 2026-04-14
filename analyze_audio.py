import sys
import librosa
import numpy as np

audio_path = sys.argv[1]
fps = int(sys.argv[2])
output_path = sys.argv[3]

y, sr = librosa.load(audio_path, sr=None, mono=True)

samples_per_frame = int(sr / fps)

amplitudes = []
for i in range(0, len(y), samples_per_frame):
    frame = y[i:i + samples_per_frame]
    if len(frame) == 0:
        break
    amplitudes.append(np.mean(np.abs(frame)))

# Normalize (optional but recommended)
amplitudes = np.array(amplitudes)
amplitudes /= amplitudes.max()

np.savetxt(output_path, amplitudes, delimiter=",")

print(amplitudes)