// =============================================================================
// back_solar_cap.scad
// Back solar and electronics cap.
//
// 28 mm outer diameter by default, with the same 26 mm lamb toggle as the
// front cap. The cavity holds a 24 mm circular Printed Circuit Board (PCB)
// and a rechargeable lithium coin cell. The outer face has a recessed pocket
// for a 25 mm epoxy-dome solar panel, a matching silicone O-ring gland,
// push-to-unlock locking-tooth pockets, and a shallow two-pin spanner recess
// around the solar bezel.
// =============================================================================

include <params.scad>

module back_solar_cap() {
    difference() {
        rounded_cylinder(TAG_OD, BACK_CAP_H, CAP_FILLET);

        // Recessed pocket for the 25 mm epoxy-dome solar panel.
        translate([0, 0, -0.01])
            cylinder(h = SOLAR_POCKET_DEPTH + 0.01, d = SOLAR_POCKET_D);

        // Printed Circuit Board (PCB) well, sitting under the solar pocket.
        translate([0, 0, BACK_FACE_T])
            cylinder(h = BACK_PCB_H + 0.02, d = PCB_POCKET_D);

        // Rechargeable coin-cell well.
        translate([0, 0, BACK_FACE_T + BACK_PCB_H])
            cylinder(h = BACK_CELL_H + 0.02, d = RECHARGE_POCKET_D);

        // Contact window through the shelf into the hub well.
        translate([0, 0, BACK_FACE_T + BACK_PCB_H + BACK_CELL_H - 0.02])
            cylinder(h = SHELF_T + 0.08, d = CONTACT_WINDOW_D);

        // Hub well for the back-end stud bayonet.
        translate([0, 0, BACK_CAP_H - HUB_WELL_DEPTH])
            cylinder(h = HUB_WELL_DEPTH + 0.02, d = HUB_WELL_D);

        bayonet_slot_set(BACK_CAP_H);

        translate([0, 0, BACK_CAP_H - TOOTH_H - 0.04])
            lock_pocket_ring();

        translate([0, 0, BACK_CAP_H - GLAND_D])
            oring_gland_cut();

        // Two-pin recess around the solar bezel.
        two_pin_recess(BACK_PIN_PCD, BACK_PIN_D);
    }
}

if (is_undef(HOUSING_ASSEMBLY))
    back_solar_cap();
