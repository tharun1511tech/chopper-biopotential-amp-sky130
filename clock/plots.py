import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

note = "simulated, SKY130, ideal bias currents"

# 1. waveform (columns: time, cap, time, out)
d = np.loadtxt("wave.txt")
t = d[:, 0] * 1e3
cap = d[:, 1]
out = d[:, 3]
m = (t >= 5.0) & (t <= 8.0)
fig, ax = plt.subplots(2, 1, sharex=True, figsize=(8, 5))
ax[0].plot(t[m], cap[m])
ax[0].set_ylabel("capacitor (V)")
ax[0].set_title("Waveform, tt, 27 C, 1.25 V (" + note + ")")
ax[1].plot(t[m], out[m])
ax[1].set_ylabel("output (V)")
ax[1].set_xlabel("time (ms)")
fig.tight_layout()
fig.savefig("plot1_waveform.png", dpi=150)

# 2. frequency vs supply (27 C, tt)
v = [1.0, 1.1, 1.2, 1.25, 1.3, 1.4]
fv = [2623.29, 2332.08, 2102.6, 2004.8, 1914.24, 1756.85]
plt.figure(figsize=(7, 4.5))
plt.plot(v, fv, "o-")
plt.axhline(2004.8 * 1.10, ls="--", color="gray")
plt.axhline(2004.8 * 0.90, ls="--", color="gray")
plt.xlabel("supply (V)")
plt.ylabel("frequency (Hz)")
plt.title("Frequency vs supply, 27 C, tt (dashed = +/-10 %)\n" + note)
plt.tight_layout()
plt.savefig("plot2_supply.png", dpi=150)

# 3. frequency vs temperature (1.25 V, tt)
tc = [-20, 0, 27, 55, 85]
ft = [1963.86, 1979.41, 2004.8, 2032.52, 2059.31]
plt.figure(figsize=(7, 4.5))
plt.plot(tc, ft, "o-")
plt.axhline(2004.8 * 1.15, ls="--", color="gray")
plt.axhline(2004.8 * 0.85, ls="--", color="gray")
plt.xlabel("temperature (C)")
plt.ylabel("frequency (Hz)")
plt.title("Frequency vs temperature, 1.25 V, tt (dashed = +/-15 %)\n" + note)
plt.tight_layout()
plt.savefig("plot3_temperature.png", dpi=150)

# 4. corners (1.25 V, 27 C)
names = ["tt", "ss", "ff", "sf", "fs"]
fc = [2004.8, 1985.7, 2037.49, 1971.6, 2064.41]
plt.figure(figsize=(7, 4.5))
plt.bar(names, fc)
plt.axhline(2004.8 * 1.15, ls="--", color="gray")
plt.axhline(2004.8 * 0.85, ls="--", color="gray")
plt.ylim(1500, 2500)
plt.ylabel("frequency (Hz)")
plt.title("Frequency in each corner, 1.25 V, 27 C (dashed = +/-15 %)\n" + note)
plt.tight_layout()
plt.savefig("plot4_corners.png", dpi=150)
print("done")