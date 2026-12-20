// ==========================================
// Project: AFO with Strap Holes - V4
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

// --- THE MAIN SHAPE ---
difference() {
    
    // 1. THE BASE BRACE
    union() {
        
        // A. Calf Shell (Half Cylinder)
        difference() {
            cylinder(h = leg_height, r = leg_radius);
            cylinder(h = leg_height, r = leg_radius - wall_thickness);
            // Cut the back half to make it open
            translate([-100, -100, -10]) {
                cube([200, 100, 200]);
            }
        }
        
        // B. Foot Plate (Flat part)
        translate([-leg_radius, -leg_radius, 0]) {
            cube([leg_radius * 2, foot_length - 25, wall_thickness]); 
        }
        
        // C. Foot Plate (Toe Spring)
        translate([-leg_radius, -leg_radius + (foot_length - 25), 0]) {
            rotate([toe_spring_angle, 0, 0]) { 
                cube([leg_radius * 2, 25, wall_thickness]); 
            }
        }
    }

    // 2. THE FIBULA RELIEF (Carve a hole on the side)
    translate([0, leg_radius - 5, fibula_height]) {
        sphere(r = fibula_relief_r + 2); 
    }

    // 3. THE STRAP HOLES (Punching holes for Velcro)
    // We use a 'for' loop to make two holes at different heights!
    for (z_pos = [40, 80]) { 
        // Left side hole
        translate([-leg_radius + 5, 0, z_pos]) {
            rotate([0, 90, 0]) {
                cylinder(h = leg_radius * 2, r = 4, center = true);
            }
        }
        // Right side hole
        translate([leg_radius - 5, 0, z_pos]) {
            rotate([0, 90, 0]) {
                cylinder(h = leg_radius * 2, r = 4, center = true);
            }
        }
    }
}
