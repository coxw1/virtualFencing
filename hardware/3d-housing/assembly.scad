// =============================================================================
// assembly.scad
// 4-part hollow-core donut-stud assembly.
//
// VIEW:
//   "assembled"  Parts 1-4 locked on the ear axis
//   "exploded"   the same parts separated along the tag axis
//   "front"      front / battery face
//   "back"       back / solar face
//   "both"       assembled view beside the exploded view
//
// Reference solids are visualisation aids only.
// =============================================================================

HOUSING_ASSEMBLY = true;

include <params.scad>
include <back_solar_module.scad>
include <male_back_donut.scad>
include <female_front_donut.scad>
include <front_battery_module.scad>
include <spanner_tool.scad>

VIEW = "both";
EXPLODE = 28.0;

module oring_visual() {
    color("Black")
        rotate_extrude(convexity = 4)
            translate([ORING_MEAN_R, 0])
                circle(d = ORING_CS);
}

module solar_dome() {
    color("MidnightBlue")
        union() {
            cylinder(h = 0.40, d = SOLAR_D);
            translate([0, 0, 0.40])
                scale([1, 1, SOLAR_DOME_H / (SOLAR_D / 2)])
                    sphere(d = SOLAR_D);
        }
}

module placed_parts(explode = 0) {
    half = EAR_SPAN / 2;

    // Part 2, male back donut. Ear face toward the ear, cup toward +Z.
    color("Gainsboro")
        translate([0, 0, half + explode * 0.35])
            male_back_donut();

    // Part 1, back solar module, nested in the Part 2 cup.
    // Mirror in Z so the solar face points +Z and the pentagon stays aligned.
    color("DimGray")
        translate([0, 0, half + DONUT_FLOOR_T + PART1_H + explode * 1.55])
            mirror([0, 0, 1])
                back_solar_module();

    translate([0, 0, half + DONUT_FLOOR_T + explode * 1.15])
        oring_visual();

    translate([0, 0, half + DONUT_FLOOR_T + PART1_H + explode * 1.95])
        solar_dome();

    // Part 3, female front donut. Built cup-up, then mirrored so the cup
    // opens toward -Z and the socket pentagon stays aligned with Part 2.
    color("Gainsboro")
        translate([0, 0, -half - explode * 0.35])
            mirror([0, 0, 1])
                female_front_donut();

    // Part 4, front battery module, nested in the Part 3 cup.
    color("DimGray")
        translate([0, 0, -half - DONUT_FLOOR_T - PART4_H - explode * 1.55])
            front_battery_module();

    translate([0, 0, -half - DONUT_FLOOR_T - explode * 1.15])
        oring_visual();
}

module assembled_tag() {
    placed_parts(0);
}

module exploded_tag() {
    placed_parts(EXPLODE);
    color("SteelBlue")
        translate([DONUT_OD + 14, 0, 0])
            rotate([90, 0, 90])
                spanner_tool();
}

if (VIEW == "assembled") {
    assembled_tag();
} else if (VIEW == "exploded") {
    exploded_tag();
} else if (VIEW == "front") {
    // Battery face toward -Z; camera looks from the front.
    assembled_tag();
} else if (VIEW == "back") {
    // Solar face toward +Z; camera looks from the back.
    assembled_tag();
} else {
    translate([-DONUT_OD - 8, 0, 0])
        assembled_tag();
    translate([ DONUT_OD + 12, 0, 0])
        exploded_tag();
}
