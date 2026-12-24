// =============================================================================
// assembly.scad
// Dual-button ear tag assembly.
//
// VIEW selects the drawing:
//   "assembled"  both caps locked on the permanent centre stud
//   "exploded"   caps, cells, Printed Circuit Board (PCB), solar panel,
//                O-rings, and stud separated along the tag axis
//   "both"       assembled view beside the exploded view
//
// Reference solids (cells, PCB, solar dome, O-rings) are visualisation aids
// only. They are not exported as printable housing parts.
// =============================================================================

HOUSING_ASSEMBLY = true;

include <params.scad>
include <stud.scad>
include <front_cap.scad>
include <back_solar_cap.scad>
include <spanner_tool.scad>

VIEW = "both";
EXPLODE = 14.0;

module primary_cell() {
    color("Silver")
        cylinder(h = PRIMARY_H, d = PRIMARY_D);
}

module recharge_cell() {
    color("DimGray")
        cylinder(h = RECHARGE_H, d = RECHARGE_D);
}

module pcb_disc() {
    color("ForestGreen")
        cylinder(h = PCB_T, d = PCB_D);
}

module solar_dome() {
    color("MidnightBlue")
        union() {
            cylinder(h = 0.45, d = SOLAR_D);
            translate([0, 0, 0.45])
                scale([1, 1, SOLAR_DOME_H / (SOLAR_D / 2)])
                    sphere(d = SOLAR_D);
        }
}

module oring_visual() {
    color("Black")
        rotate_extrude(convexity = 4)
            translate([ORING_MEAN_R, 0])
                circle(d = ORING_CS);
}

module assembled_tag() {
    half_span = EAR_SPAN / 2;
    front_flange_outer = -(half_span + FLANGE_T);
    back_flange_outer  =  (half_span + FLANGE_T);

    color("Gainsboro")
        stud();

    // Front cap: rotate so the inner mating face points toward +Z / the stud,
    // then lift it until that face seats on the front flange.
    color("Goldenrod")
        translate([0, 0, front_flange_outer + FRONT_CAP_H - 0.05])
            rotate([180, 0, 0])
                front_cap();

    // Back cap: rotate so the inner mating face points toward -Z / the stud.
    color("DimGray")
        translate([0, 0, back_flange_outer + BACK_CAP_H + 0.05])
            rotate([180, 0, 0])
                back_solar_cap();
}

module exploded_tag() {
    half_span = EAR_SPAN / 2;
    front_flange_outer = -(half_span + FLANGE_T);
    back_flange_outer  =  (half_span + FLANGE_T);

    color("Gainsboro")
        stud();

    // Front O-ring, primary cell, and front cap.
    translate([0, 0, front_flange_outer - EXPLODE * 0.35])
        oring_visual();

    translate([0, 0, front_flange_outer - EXPLODE * 1.15 - PRIMARY_H])
        primary_cell();

    color("Goldenrod")
        translate([0, 0, front_flange_outer - EXPLODE * 1.85 + FRONT_CAP_H])
            rotate([180, 0, 0])
                front_cap();

    // Back O-ring, rechargeable cell, Printed Circuit Board (PCB),
    // solar dome, and back cap.
    translate([0, 0, back_flange_outer + EXPLODE * 0.35])
        oring_visual();

    translate([0, 0, back_flange_outer + EXPLODE * 0.85])
        recharge_cell();

    translate([0, 0, back_flange_outer + EXPLODE * 1.25])
        pcb_disc();

    translate([0, 0, back_flange_outer + EXPLODE * 1.70])
        solar_dome();

    // Keep the solar face upward in the exploded drawing so the pocket reads clearly.
    color("DimGray")
        translate([0, 0, back_flange_outer + EXPLODE * 2.35])
            back_solar_cap();

    // Service tool, parked beside the exploded stack.
    color("SteelBlue")
        translate([TAG_OD + 16, 0, 0])
            rotate([90, 0, 90])
                spanner_tool();
}

if (VIEW == "assembled") {
    assembled_tag();
} else if (VIEW == "exploded") {
    exploded_tag();
} else {
    translate([-TAG_OD - 8, 0, 0])
        assembled_tag();
    translate([ TAG_OD + 10, 0, 0])
        exploded_tag();
}
