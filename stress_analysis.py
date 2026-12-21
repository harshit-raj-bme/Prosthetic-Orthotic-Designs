# ==========================================
# Project: AFO Structural Integrity & Stress Analysis
# Researcher: Harshit Raj
# ==========================================

import numpy as np
import matplotlib.pyplot as plt

# --- PATIENT & DESIGN PARAMETERS ---
patient_mass_kg = 80        # Weight of the patient
gravity = 9.81              # m/s^2
foot_length_m = 0.09        # 90mm converted to meters
foot_width_m = 0.08         # 80mm converted to meters
plate_thickness_m = 0.008   # 8mm converted to meters

# --- MATERIAL PROPERTIES (PETG - Common 3D Printing Plastic) ---
yield_strength_Pa = 50e6    # 50 MPa (The point where plastic permanently bends)
youngs_modulus_Pa = 2.1e9   # 2.1 GPa (Stiffness of PETG)

# --- PHYSICS CALCULATIONS (Class 11 Mechanics) ---
# 1. Calculate the Force (Weight) applied at the heel during a hard step
# We add a 20% safety margin for dynamic impact (walking/running)
force_N = (patient_mass_kg * gravity) * 1.2 

# 2. Calculate the Maximum Bending Moment (M = Force x Distance)
# The worst-case scenario is the full weight at the very edge of the heel
max_moment_Nm = force_N * foot_length_m

# 3. Calculate the Moment of Inertia (I) for a rectangular foot plate
# Formula: I = (width * thickness^3) / 12
moment_of_inertia_m4 = (foot_width_m * (plate_thickness_m ** 3)) / 12

# 4. Calculate Maximum Bending Stress (Sigma = M * y / I)
# y is the distance from the center to the outer edge (thickness / 2)
y_m = plate_thickness_m / 2
max_stress_Pa = (max_moment_Nm * y_m) / moment_of_inertia_m4
max_stress_MPa = max_stress_Pa / 1e6

# 5. Calculate Factor of Safety (FoS)
# FoS = Yield Strength / Max Stress. (Engineers want FoS > 2.0 for medical devices)
factor_of_safety = yield_strength_Pa / max_stress_Pa

# --- PRINT THE ENGINEERING REPORT ---
print("=========================================")
print("AFO V6 STRUCTURAL INTEGRITY REPORT")
print("=========================================")
print(f"Patient Mass         : {patient_mass_kg} kg")
print(f"Max Impact Force     : {force_N:.2f} Newtons")
print(f"Max Bending Stress   : {max_stress_MPa:.2f} MPa")
print(f"Material Yield Limit : {yield_strength_Pa / 1e6:.2f} MPa")
print("-----------------------------------------")
print(f"FACTOR OF SAFETY (FoS): {factor_of_safety:.2f}")
print("=========================================")

if factor_of_safety >= 2.0:
    print("✅ VERDICT: SAFE FOR CLINICAL USE (FoS > 2.0)")
elif factor_of_safety >= 1.5:
    print("⚠️ VERDICT: ACCEPTABLE FOR LIGHT DUTY (FoS > 1.5)")
else:
    print("❌ VERDICT: DANGER - DESIGN WILL FAIL UNDER LOAD!")
print("=========================================\n")

# --- PLOTTING THE STRESS DISTRIBUTION ---
# Simulating the stress along the length of the foot plate
distance_m = np.linspace(0, foot_length_m, 100)
stress_distribution_Pa = (force_N * distance_m * y_m) / moment_of_inertia_m4
stress_distribution_MPa = stress_distribution_Pa / 1e6

plt.figure(figsize=(10, 6))
plt.plot(distance_m * 1000, stress_distribution_MPa, color='red', linewidth=2.5, label='Bending Stress on Foot Plate')
plt.axhline(y=yield_strength_Pa / 1e6, color='black', linestyle='--', label=f'PETG Yield Limit ({yield_strength_Pa/1e6} MPa)')

plt.title('Bending Stress Distribution on 3D-Printed AFO Foot Plate', fontsize=14, fontweight='bold')
plt.xlabel('Distance from Heel (mm)', fontsize=12)
plt.ylabel('Stress (MPa)', fontsize=12)
plt.grid(True, alpha=0.3)
plt.legend()

# Add the Verdict to the graph
verdict_text = f"Max Stress: {max_stress_MPa:.2f} MPa\nFactor of Safety: {factor_of_safety:.2f}"
props = dict(boxstyle='round', facecolor='lightgreen' if factor_of_safety >= 2.0 else 'lightcoral', alpha=0.5)
plt.text(0.05, 0.95, verdict_text, transform=plt.gca().transAxes, fontsize=12, verticalalignment='top', bbox=props)

plt.savefig('afo_stress_analysis.png', dpi=300)
print("✅ Stress graph saved as afo_stress_analysis.png")

plt.show()
