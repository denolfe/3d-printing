// Deck Chair Feet
// A cylindrical foot cap with center hole and chamfered edge

// Parameters
outer_diameter = 36.5;  // [30:50] Outer diameter in mm
height = 10;           // [5:15] Height in mm
hole_diameter = 21.5;   // [15:30] Center hole diameter in mm
chamfer = 2;          // [0.5:3] Chamfer size in mm

// Model
difference() {
    cylinder(h = height, d = outer_diameter, $fn = 256);

    // Center hole
    translate([0, 0, -0.1])
        cylinder(h = height + 0.2, d = hole_diameter, $fn = 256);

    // Top outer chamfer
    translate([0, 0, height - chamfer])
        difference() {
            cylinder(h = chamfer + 0.1, d = outer_diameter + 0.2, $fn = 256);
            cylinder(h = chamfer + 0.1, d1 = outer_diameter, d2 = outer_diameter - chamfer * 2, $fn = 256);
        }
}
