// ==========================================
// Project: Ankle-Foot Orthosis (AFO) - V1
// Researcher: Harshit Raj
// ==========================================

// --- PATIENT PARAMETERS (Change these to fit different patients!) ---
leg_radius = 40;      // Radius of the patient's calf (in mm)
leg_height = 120;     // Height of the brace up the calf
wall_thickness = 8;   // Thickness of the plastic brace
foot_length = 90;     // Length of the foot plate

// --- 1. THE CALF SHELL (Wraps around Tibia/Fibula) ---
// We use intersection to cut a full cylinder in half, making it an open brace.
intersection() {
    difference() {
        cylinder(h = leg_height, r = leg_radius); // Outer shell
        cylinder(h = leg_height, r = leg_radius - wall_thickness); // Inner hollow space
    }
    // This box cuts the cylinder in half so the leg can slide in
    cube([leg_radius * 2, leg_radius * 2, leg_height + 10], center = true); 
}

// --- 2. THE FOOT PLATE (Supports the bottom of the foot) ---
// We translate (move) it to the bottom of the calf shell
translate([-leg_radius, -leg_radius, 0]) {
    cube([leg_radius * 2, foot_length, wall_thickness]); 
}

// --- 3. THE STRAP HOLES (For Velcro straps) ---
// We punch two holes through the top of the calf shell
translate([0, -leg_radius + 5, leg_height - 30]) {
    cylinder(h = wall_thickness + 2, r = 4, center = true);
}
translate([0, -leg_radius + 5, leg_height - 60]) {
    cylinder(h = wall_thickness + 2, r = 4, center = true);
}
