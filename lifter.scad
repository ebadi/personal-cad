// unit: mm
wall_t = 5;      // Side wall thickness
gap_w  = 20;     // Inner gap width
base_h = 20;     // Bottom base height
slot_h = 15;     // Height of the cutout
depth  = 30;     // Total depth

total_width = (wall_t * 2) + gap_w;
total_height = base_h + slot_h;

module u_channel() {
    difference() {
        cube([total_width, depth, total_height]);
        
        translate([wall_t, -0.05, base_h])
            cube([gap_w, depth + 0.1, slot_h + 0.1]);
    }
}

u_channel();