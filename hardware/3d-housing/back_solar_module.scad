// =============================================================================
// back_solar_module.scad
// Part 1 — Back Solar Module, 26 mm outer diameter.
//
// Nests flush inside the raised cup rim of Part 2.
// Outer-to-inner stack: ~24 mm dome solar recess, small rechargeable lithium
// pocket, then a 22-24 mm circular Printed Circuit Board (PCB) shelf.
// Inner face: male push-and-twist bayonet shaft, 5 spring-pin pockets in a
// pentagon, and a silicone O-ring groove near the outer edge.
//
// Local coordinates: outer solar face at Z = 0, inner face at Z = PART1_H,
// bayonet shaft continuing toward +Z.
// =============================================================================

include <params.scad>

module back_solar_module() {
    difference() {
        union() {
            rounded_cylinder(MODULE_OD, PART1_H, MODULE_FILLET);

            // Male bayonet shaft. It passes through Parts 2 and 3 and carries
            // the backup-power contacts that meet Part 4.
            translate([0, 0, PART1_H - 0.05])
                cylinder(h = SHAFT_LEN + 0.05, d = SHAFT_D);
            translate([0, 0, PART1_H + SHAFT_LEN - LUG_FROM_TIP - LUG_THICK])
                bayonet_lug_set();
        }

        // Solar recess on the outer face.
        translate([0, 0, -0.01])
            cylinder(h = SOLAR_POCKET_DEPTH + 0.01, d = SOLAR_POCKET_D);

        // Small rechargeable cell pocket.
        translate([0, 0, PART1_FACE_T])
            cylinder(h = RECHARGE_POCKET_H + 0.02, d = RECHARGE_POCKET_D);

        // Printed Circuit Board (PCB) shelf toward the inner face.
        translate([0, 0, PART1_FACE_T + RECHARGE_POCKET_H])
            cylinder(h = PCB_POCKET_H + 0.02, d = PCB_POCKET_D);

        // Conductor bore through the bayonet shaft.
        translate([0, 0, PART1_FACE_T + RECHARGE_POCKET_H + PCB_POCKET_H - 0.05])
            cylinder(h = PART1_H + SHAFT_LEN, d = SHAFT_BORE_D);

        // Five spring-pin pockets that press the Part 2 contact pads.
        translate([0, 0, PART1_H - SPRING_PIN_DEPTH])
            pentagon_ring()
                cylinder(h = SPRING_PIN_DEPTH + 0.02, d = SPRING_PIN_D);

        // Silicone O-ring groove near the outer edge of the inner face.
        translate([0, 0, PART1_H - GLAND_D])
            oring_gland_cut();
    }
}

if (is_undef(HOUSING_ASSEMBLY))
    back_solar_module();
