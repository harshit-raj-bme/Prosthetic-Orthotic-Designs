// ==========================================
// Project: AFO with Smooth Heel Cup - V5.1
// Researcher: Harshit Raj
// ==========================================

// --- PATIENT PARAMETERS ---
leg_radius = 40;      
leg_height = 120;     
wall_thickness = 8;   
foot_length = 90;     
toe_spring_angle = 15; 

// --- ANATOMY PARAMETERS ---
fibula_relief_r = 12; 
fibula_height = 90;   
heel_cup_r = 18;      // Slightly larger for a better fit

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
        
        // B. Foot Plate with SMOOTH Heel Cup
        translate([-leg_radius, -leg_radius, 0]) {
            difference() {
                // The main flat block of the foot
                cube([leg_radius * 2, foot_length, wall_thickness]);
                
                // CARVE THE HEEL CUP: 
                // We move it UP (Z) so it only cuts the top surface.
                // We move it INWARD (Y) so it doesn't cut the back edge sharply.
                translate([0, foot_length - 8, wall_thickness]) {
                    sphere(r = heel_cup_r);
                }
            }
        }
        
        // C. Toe Spring (The upward curve at the front)
        translate([-leg_radius, -leg_radius, 0]) {
            rotate([toe_spring_angle, 0, 0]) { 
                translate([0, foot_length - 25, 0]) {
                    cube([leg_radius * 2, 25, wall_thickness]); 
                }
            }
        }
    }

    // 2. THE FIBULA RELIEF
    translate([0, leg_radius - 5, fibula_height]) {
        sphere(r = fibula_relief_r + 2); 
    }

    // 3. THE STRAP HOLES
    for (z_pos = [40, 80]) { 
        translate([-leg_radius + 5, 0, z_pos]) {
            rotate([0, 90, 0]) { cylinder(h = leg_radius * 2, r = 4, center = true); }
        }
        translate([leg_radius - 5, 0, z_pos]) {
            rotate([0, 90, 0]) { cylinder(h = leg_radius * 2, r = 4, center = true); }
        }
    }
}
