// =============================================================================
// spanner_tool.scad
// Two-pin spanner for twisting Part 4, and Part 1 if a matching recess is used.
//
// Seat the pins in the outer-face recesses, push lightly to keep the module
// seated, then twist to lock or unlock the central bayonet.
// =============================================================================

include <params.scad>

module crush_pad() {
    hull() {
        translate([-TOOL_LEN / 2 + 10.0, 0, 0])
            cylinder(h = TOOL_T, r = TOOL_W / 2);
        translate([ TOOL_LEN / 2 - 10.0, 0, 0])
            cylinder(h = TOOL_T, r = TOOL_W / 2);
    }
}

module grip_ridges() {
    for (x = [-7, -4.5, -2, 2, 4.5, 7])
        translate([x, 0, TOOL_T - 0.45])
            hull() {
                translate([0, -TOOL_W / 2 + 2.2, 0])
                    cylinder(h = 0.50, r = 0.55);
                translate([0,  TOOL_W / 2 - 2.2, 0])
                    cylinder(h = 0.50, r = 0.55);
            }
}

module pin_pair(pcd, pin_d) {
    for (a = [0, 180])
        rotate([0, 0, a])
            translate([pcd / 2, 0, TOOL_T - 0.15])
                cylinder(h = TOOL_PIN_H + 0.15, d = pin_d);
}

module spanner_tool() {
    difference() {
        union() {
            crush_pad();
            grip_ridges();

            translate([-TOOL_LEN / 2 + 10.0, 0, 0])
                cylinder(h = TOOL_T, d = FRONT_PIN_PCD + 6.0);
            translate([-TOOL_LEN / 2 + 10.0, 0, 0])
                pin_pair(FRONT_PIN_PCD, PIN_D - PIN_CLEAR);

            translate([ TOOL_LEN / 2 - 10.0, 0, 0])
                cylinder(h = TOOL_T, d = FRONT_PIN_PCD + 6.0);
            translate([ TOOL_LEN / 2 - 10.0, 0, 0])
                pin_pair(FRONT_PIN_PCD, PIN_D - PIN_CLEAR);
        }

        translate([0, 0, -0.1])
            cylinder(h = TOOL_T + 0.3, d = KEYRING_HOLE_D);

        for (s = [-1, 1])
            translate([0, s * (TOOL_W / 2 + 2.4), -0.1])
                cylinder(h = TOOL_T + 0.3, r = 3.4);
    }
}

if (is_undef(HOUSING_ASSEMBLY))
    spanner_tool();
