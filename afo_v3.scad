// ==========================================
// Project: AFO with Toe Spring - V3
// Researcher: Harshit Raj
// ==========================================

// --- PATIENT PARAMETERS ---
leg_radius = 40;      
leg_height = 120;     
wall_thickness = 8;   
foot_length = 90;     
toe_spring_angle = 15; // Upward curve in degrees

// --- ANATOMY PARAMETERS ---
fibula_relief_r = 12; 
fibula_height = 90;   

// --- THE MAIN SHAPE ---
difference() {
    
    // 1. THE BASE BRACE
    union() {
        
        // A. Calf Shell (Half Cylinder)
        difference() {
            cylinder(h = leg_height, r = leg_radius);
            cylinder(h = leg_height, r = leg_radius - wall_thickness);
            translate([-100, -100, -10]) {
                cube([200, 100, 200]);
            }
        }
        
        // B. Foot Plate with Toe Spring
        // Flat part of the foot (under the heel and arch)
        translate([-leg_radius, -leg_radius, 0]) {
            cube([leg_radius * 2, foot_length - 25, wall_thickness]); 
        }
        
        // Curved part of the foot (the Toe Spring)
        translate([-leg_radius, -leg_radius + (foot_length - 25), 0]) {
            rotate([toe_spring_angle, 0, 0]) { // Rotates the front UP
                cube([leg_radius * 2, 25, wall_thickness]); 
            }
        }
    }

    // 2. THE FIBULA RELIEF (Carve a hole on the side)
    translate([0, leg_radius - 5, fibula_height]) {
        sphere(r = fibula_relief_r + 2); 
    }
}
