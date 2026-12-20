// ==========================================
// Project: AFO with Fibula Head Relief - V2
// Researcher: Harshit Raj
// ==========================================

// --- PATIENT PARAMETERS ---
leg_radius = 40;      
leg_height = 120;     
wall_thickness = 8;   
foot_length = 90;     

// --- ANATOMY PARAMETERS ---
fibula_relief_r = 12; 
fibula_height = 90;   

// --- THE MAIN SHAPE ---
difference() {
    
    // 1. THE BASE BRACE (Union of Shell and Foot)
    union() {
        
        // A. Calf Shell (Half Cylinder)
        difference() {
            // Outer solid cylinder
            cylinder(h = leg_height, r = leg_radius);
            // Inner hollow cylinder
            cylinder(h = leg_height, r = leg_radius - wall_thickness);
            // The Cutter: A huge box that removes the back half (Y < 0)
            translate([-100, -100, -10]) {
                cube([200, 100, 200]);
            }
        }
        
        // B. Foot Plate
        translate([-leg_radius, -leg_radius, 0]) {
            cube([leg_radius * 2, foot_length, wall_thickness]); 
        }
    }

    // 2. THE FIBULA RELIEF (Carve a hole on the side)
    // The side of the leg is at Y = leg_radius (approx 40)
    translate([0, leg_radius - 5, fibula_height]) {
        sphere(r = fibula_relief_r + 2); 
    }
}
