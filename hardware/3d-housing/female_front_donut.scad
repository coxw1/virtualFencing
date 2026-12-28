// =============================================================================
// female_front_donut.scad
// Part 3 — Female Front Donut Stud, 30 mm outer diameter.
//
// Matching permanent ring for the front of the ear. The raised cup shields
// Part 4. The 12 mm centre bore clears the bayonet. The cup floor has 5
// contact-pad pockets. The ear face has 5 one-way snap-lock sockets that
// receive the Part 2 spikes after they pierce the ear.
//
// Local coordinates: ear-facing face at Z = 0, cup opening toward +Z.
// The assembly mirrors the part so the cup opens toward the front of the ear.
// Sockets open on the ear face and run into the floor.
// =============================================================================

include <params.scad>

module female_front_donut() {
    // Build with the cup opening toward +Z, then the assembly flips the part.
    difference() {
        difference() {
            rounded_cylinder(DONUT_OD, PART3_H, DONUT_FILLET);
            translate([0, 0, DONUT_FLOOR_T])
                cylinder(h = PART3_RIM_H + 0.02, d = CUP_ID);
        }

        translate([0, 0, -0.05])
            cylinder(h = PART3_H + 0.10, d = BORE_D);

        translate([0, 0, DONUT_FLOOR_T - PAD_DEPTH])
            pentagon_ring()
                cylinder(h = PAD_DEPTH + 0.02, d = PAD_D);

        // One-way receiver sockets on the ear-facing floor.
        pentagon_ring()
            snap_socket_cut();
    }
}

if (is_undef(HOUSING_ASSEMBLY))
    female_front_donut();
