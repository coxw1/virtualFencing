// =============================================================================
// front_battery_module.scad
// Part 4 — Front Battery Module, 26 mm outer diameter.
//
// Nests flush inside the raised cup rim of Part 3.
// Holds a CR2450 coin cell, with USE_CR2477 selecting the taller CR2477 cell.
// Inner face: female push-and-twist bayonet sleeve that reaches through the
// bores of Parts 3 and 2 and locks onto the Part 1 shaft, plus a silicone
// O-ring groove. Outer face: two shallow spanner pin holes.
//
// Local coordinates: outer face at Z = 0, inner face at Z = PART4_H,
// female sleeve continuing toward +Z.
// =============================================================================

include <params.scad>

module front_battery_module() {
    difference() {
        union() {
            rounded_cylinder(MODULE_OD, PART4_H, MODULE_FILLET);

            // Female bayonet sleeve.
            translate([0, 0, PART4_H - 0.05])
                cylinder(h = SLEEVE_LEN + 0.05, d = SLEEVE_OD);
        }

        // Primary coin-cell pocket.
        translate([0, 0, PART4_FACE_T])
            cylinder(h = PRIMARY_POCKET_H + 0.02, d = PRIMARY_POCKET_D);

        // Sleeve bore. It stops above the coin-cell pocket so the shaft cannot enter the cell.
        translate([0, 0, PART4_FACE_T + PRIMARY_POCKET_H - 0.02])
            cylinder(h = PART4_H + SLEEVE_LEN, d = SLEEVE_ID);

        // Entry slots run from the sleeve mouth down to the lock tracks in the shelf.
        // The tracks sit where the shaft lugs land, above the coin cell.
        lock_z = PART4_H - LOCK_Z_FROM_INNER;
        slot_w = LUG_RADIAL + 0.70;
        for (i = [0 : LUG_COUNT - 1])
            rotate([0, 0, i * 360 / LUG_COUNT]) {
                translate([SHAFT_R - 0.20, -slot_w / 2, lock_z])
                    cube([LUG_OUTER_R - SHAFT_R + 0.55,
                          slot_w,
                          PART4_H + SLEEVE_LEN - lock_z + 0.20]);
                translate([0, 0, lock_z])
                    rotate([0, 0, -2])
                        rotate_extrude(angle = BAYONET_TURN + LUG_ANGLE + 4, convexity = 4)
                            translate([SHAFT_R - 0.10, 0])
                                square([LUG_OUTER_R - SHAFT_R + 0.45,
                                        LUG_THICK + 2 * MATE_CLEARANCE]);
            }

        // Spring-pin pockets that meet the Part 3 contact pads.
        translate([0, 0, PART4_H - SPRING_PIN_DEPTH])
            pentagon_ring()
                cylinder(h = SPRING_PIN_DEPTH + 0.02, d = SPRING_PIN_D);

        translate([0, 0, PART4_H - GLAND_D])
            oring_gland_cut();

        two_pin_recess();
    }
}

if (is_undef(HOUSING_ASSEMBLY))
    front_battery_module();
