// ==========================================
// Project: Articulated AFO with Ankle Hinge - V6
// Researcher: Harshit Raj
// ==========================================

// --- PATIENT PARAMETERS ---
leg_radius = 40;      
leg_height = 120;     
wall_thickness = 8;   
foot_length = 90;     
toe_spring_angle = 15; 
heel_cup_r = 18;      
fibula_relief_r = 12; 
fibula_height = 90;   

// --- HINGE PARAMETERS ---
hinge_r = 6;          // Radius of the hinge pin
hinge_width = 20;     // Width of the hinge block

// --- THE MAIN SHAPE ---
difference() {
    
    // 1. THE BASE BRACE (Calf + Foot)
    union() {
        
        // A. Calf Shell
        difference() {
            cylinder(h = leg_height, r = leg_radius);
            cylinder(h = leg_height, r = leg_radius - wall_thickness);
            translate([-100, -100, -10]) { cube([200, 100, 200]); }
        }
        
        // B. Foot Plate (with Heel Cup and Toe Spring)
        translate([-leg_radius, -leg_radius, 0]) {
            difference() {
                cube([leg_radius * 2, foot_length, wall_thickness]);
                translate([0, foot_length - 8, wall_thickness]) { sphere(r = heel_cup_r); }
            }
        }
        translate([-leg_radius, -leg_radius, 0]) {
            rotate([toe_spring_angle, 0, 0]) { 
                translate([0, foot_length - 25, 0]) { cube([leg_radius * 2, 25, wall_thickness]); }
            }
        }

        // C. THE HINGE BLOCKS (New in V6!)
        // We add two small blocks on the sides of the ankle to hold the pin
        translate([leg_radius - wall_thickness, -5, 0]) {
            cube([wall_thickness, hinge_width, hinge_width], center = true);
        }
        translate([-leg_radius, -5, 0]) {
            cube([wall_thickness, hinge_width, hinge_width], center = true);
        }
    }

    // 2. THE FIBULA RELIEF
    translate([0, leg_radius - 5, fibula_height]) { sphere(r = fibula_relief_r + 2); }

    // 3. THE HINGE PIN HOLE (Drilling through the blocks)
    // We use a long cylinder to punch a clean hole through both blocks
    rotate([90, 0, 0]) {
        cylinder(h = leg_radius * 2 + 20, r = hinge_r, center = true);
    }

    // 4. THE STRAP HOLES
    for (z_pos = [40, 80]) { 
        translate([-leg_radius + 5, 0, z_pos]) { rotate([0, 90, 0]) { cylinder(h = leg_radius * 2, r = 4, center = true); } }
        translate([leg_radius - 5, 0, z_pos]) { rotate([0, 90, 0]) { cylinder(h = leg_radius * 2, r = 4, center = true); } }
    }
}
