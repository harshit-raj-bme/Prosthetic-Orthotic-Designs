# ==========================================
# Project: Ankle Joint Gait Analysis
# Researcher: Harshit Raj
# ==========================================

import numpy as np
import matplotlib.pyplot as plt

# --- THE GAIT CYCLE ---
# A walking cycle is 0% to 100%. 
gait_cycle = np.linspace(0, 100, 100)

# --- ANKLE BIOMECHANICS ---
# When we walk, our ankle bends up (dorsiflexion) and down (plantarflexion).
# This is a simplified mathematical model of that movement.
ankle_angle = 15 * np.sin(np.deg2rad(gait_cycle * 3.6)) 

# --- PLOTTING THE DATA ---
plt.figure(figsize=(8, 5))
plt.plot(gait_cycle, ankle_angle, label='Ankle Angle', color='blue', linewidth=2)

# Add clinical markers
plt.axhline(0, color='black', linewidth=1, linestyle='--') # Zero degree line
plt.title('Ankle Joint Angle During Normal Gait Cycle', fontsize=14)
plt.xlabel('Gait Cycle (%)', fontsize=12)
plt.ylabel('Angle (degrees)', fontsize=12)
plt.grid(True, alpha=0.3)
plt.legend()

# Save the graph as an image for your research portfolio
plt.savefig('gait_cycle_graph.png', dpi=300)
print("✅ Graph saved as gait_cycle_graph.png")

plt.show()
