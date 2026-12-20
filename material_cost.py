# ==========================================
# Project: AFO Material Cost Calculator
# Researcher: Harshit Raj
# ==========================================

# --- PATIENT PARAMETERS (From OpenSCAD) ---
leg_radius = 40       # mm
leg_height = 120      # mm
wall_thickness = 8    # mm
foot_length = 90      # mm

# --- MANUFACTURING PARAMETERS ---
plastic_density = 1.24  # g/cm^3 (Density of PETG, a common medical 3D printing plastic)
plastic_cost = 0.03     # Cost per gram in USD (approx. $30 per kg spool)

# --- CALCULATIONS ---
# 1. Volume of the Calf Shell (Approximate as a half-cylinder)
# Volume = pi * r^2 * h. We subtract the inner hollow part.
import math

outer_vol = math.pi * (leg_radius**2) * leg_height
inner_vol = math.pi * ((leg_radius - wall_thickness)**2) * leg_height
calf_shell_vol_mm3 = (outer_vol - inner_vol) / 2  # Divide by 2 because it's a half-shell

# 2. Volume of the Foot Plate
foot_plate_vol_mm3 = (leg_radius * 2) * foot_length * wall_thickness

# 3. Total Volume and Weight
total_vol_mm3 = calf_shell_vol_mm3 + foot_plate_vol_mm3
total_vol_cm3 = total_vol_mm3 / 1000  # Convert mm^3 to cm^3
total_weight_grams = total_vol_cm3 * plastic_density

# 4. Total Cost
total_cost_usd = total_weight_grams * plastic_cost
total_cost_inr = total_cost_usd * 83  # Approximate USD to INR conversion

# --- PRINT THE RESEARCH REPORT ---
print("=========================================")
print("AFO V4 MANUFACTURING REPORT")
print("=========================================")
print(f"Total Plastic Volume : {total_vol_cm3:.2f} cm^3")
print(f"Total Weight         : {total_weight_grams:.2f} grams")
print(f"Estimated Cost (USD) : ${total_cost_usd:.2f}")
print(f"Estimated Cost (INR) : ₹{total_cost_inr:.2f}")
print("=========================================")
