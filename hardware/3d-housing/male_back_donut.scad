// =============================================================================
// male_back_donut.scad
// Part 2 — Male Back Donut Stud, 30 mm outer diameter.
//
// Permanent ear-mounted polymer ring with a raised outer cup that shields
// Part 1. A 12 mm open bore lets the central bayonet pass through without
// touching the stud. The cup floor has 5 contact-pad pockets. The ear face
// carries 5 printable one-way barbed spikes in a matching pentagon.
//
// Local coordinates: ear-facing face at Z = 0, cup opening toward +Z,
// spikes pointing toward -Z.
// =============================================================================

include <params.scad>

module male_back_donut() {
    difference() {
        union() {
            // Donut body and raised cup rim.
            difference() {
                rounded_cylinder(DONUT_OD, PART2_H, DONUT_FILLET);
                translate([0, 0, DONUT_FLOOR_T])
                    cylinder(h = PART2_RIM_H + 0.02, d = CUP_ID);
            }

            // Printable prototype spikes. Metal spikes can replace these in
            // the same pentagon after a first fit check.
            pentagon_ring()
                barbed_spike();
        }

        // Open hollow centre bore through the whole stud.
        translate([0, 0, -0.05])
            cylinder(h = PART2_H + 0.10, d = BORE_D);

        // Flush contact-pad pockets on the cup floor.
        translate([0, 0, DONUT_FLOOR_T - PAD_DEPTH])
            pentagon_ring()
                cylinder(h = PAD_DEPTH + 0.02, d = PAD_D);
    }
}

if (is_undef(HOUSING_ASSEMBLY))
    male_back_donut();
