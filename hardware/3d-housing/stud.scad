// =============================================================================
// stud.scad
// Permanent through-ear centre stud.
//
// Smooth rounded shaft, about 4.5 mm outer diameter, with a parametric
// ear-thickness span (11 mm sheep / lamb, 13 mm cattle). Each end carries
// a comfort flange, a bayonet hub, three engagement lugs, and a ring of
// child-lock teeth that sit inside the silicone O-ring land.
// =============================================================================

include <params.scad>

module stud_shaft_and_hubs() {
    half_span = EAR_SPAN / 2;
    flange_outer_front = -(half_span + FLANGE_T);
    flange_outer_back  =  (half_span + FLANGE_T);

    rotate_extrude(convexity = 6)
        polygon(points = [
            [0, flange_outer_front - HUB_LEN],
            [HUB_R - HUB_CHAMFER, flange_outer_front - HUB_LEN],
            [HUB_R, flange_outer_front - HUB_LEN + HUB_CHAMFER],
            [HUB_R, flange_outer_front],
            [FLANGE_R - 0.35, flange_outer_front],
            [FLANGE_R, flange_outer_front + 0.35],
            [FLANGE_R, -half_span - 0.25],
            [FLANGE_R - 0.40, -half_span],
            [STUD_R + FLANGE_FILLET, -half_span],
            [STUD_R, -half_span + FLANGE_FILLET],
            [STUD_R,  half_span - FLANGE_FILLET],
            [STUD_R + FLANGE_FILLET,  half_span],
            [FLANGE_R - 0.40,  half_span],
            [FLANGE_R,  half_span + 0.25],
            [FLANGE_R, flange_outer_back - 0.35],
            [FLANGE_R - 0.35, flange_outer_back],
            [HUB_R, flange_outer_back],
            [HUB_R, flange_outer_back + HUB_LEN - HUB_CHAMFER],
            [HUB_R - HUB_CHAMFER, flange_outer_back + HUB_LEN],
            [0, flange_outer_back + HUB_LEN]
        ]);
}

module stud() {
    half_span = EAR_SPAN / 2;
    flange_outer_front = -(half_span + FLANGE_T);
    flange_outer_back  =  (half_span + FLANGE_T);
    lug_z_front = flange_outer_front - HUB_LEN + 0.55;
    lug_z_back  = flange_outer_back + HUB_LEN - 0.55 - LUG_THICK;

    difference() {
        union() {
            stud_shaft_and_hubs();

            // Front-end bayonet lugs and child-lock teeth.
            // Teeth stand proud of the cap-side flange face, toward -Z.
            translate([0, 0, lug_z_front])
                bayonet_lug_set();
            translate([0, 0, flange_outer_front + 0.15])
                mirror([0, 0, 1])
                    lock_tooth_ring();

            // Back-end bayonet lugs and child-lock teeth.
            // Teeth stand proud of the cap-side flange face, toward +Z.
            translate([0, 0, lug_z_back])
                bayonet_lug_set();
            translate([0, 0, flange_outer_back - 0.15])
                lock_tooth_ring();
        }

        // Axial interconnect bore through the permanent stud.
        translate([0, 0, flange_outer_front - HUB_LEN - 0.2])
            cylinder(h = EAR_SPAN + 2 * (FLANGE_T + HUB_LEN) + 0.4,
                     d = STUD_WIRE_BORE);
    }
}

if (is_undef(HOUSING_ASSEMBLY))
    stud();
