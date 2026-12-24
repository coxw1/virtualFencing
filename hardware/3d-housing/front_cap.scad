// =============================================================================
// front_cap.scad
// Front backup-battery cap.
//
// 28 mm outer diameter by default, with a 26 mm lamb / sheep toggle.
// Internal recess fits a 24.5 mm x 5.0 mm CR2450 primary lithium coin cell.
// Set USE_CR2477 = true in params.scad for the 24.5 mm x 7.7 mm CR2477 cell.
//
// The inner face carries:
//   - a silicone O-ring gland
//   - push-to-unlock child-lock tooth pockets inside that gland
//   - female bayonet tracks that mate with the centre-stud lugs
// The outer face carries a shallow two-pin spanner recess.
// =============================================================================

include <params.scad>

module front_cap() {
    difference() {
        rounded_cylinder(TAG_OD, FRONT_CAP_H, CAP_FILLET);

        // Primary-cell pocket, opening toward the inner shelf.
        translate([0, 0, FRONT_FACE_T])
            cylinder(h = FRONT_CELL_H + 0.02, d = PRIMARY_POCKET_D);

        // Contact / interconnect window through the shelf into the hub well.
        translate([0, 0, FRONT_FACE_T + FRONT_CELL_H - 0.02])
            cylinder(h = SHELF_T + 0.08, d = CONTACT_WINDOW_D);

        // Hub well that receives the stud bayonet hub.
        translate([0, 0, FRONT_CAP_H - HUB_WELL_DEPTH])
            cylinder(h = HUB_WELL_DEPTH + 0.02, d = HUB_WELL_D);

        // Female bayonet tracks.
        bayonet_slot_set(FRONT_CAP_H);

        // Child-lock pockets on the inner mating face, inside the O-ring.
        translate([0, 0, FRONT_CAP_H - TOOTH_H - 0.04])
            lock_pocket_ring();

        // Silicone O-ring gland. The O-ring seals the joint and returns the
        // cap axially after the unlock push.
        translate([0, 0, FRONT_CAP_H - GLAND_D])
            oring_gland_cut();

        // Shallow two-pin spanner recess on the outer face.
        two_pin_recess(FRONT_PIN_PCD);
    }
}

if (is_undef(HOUSING_ASSEMBLY))
    front_cap();
