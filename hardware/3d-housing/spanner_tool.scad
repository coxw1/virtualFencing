// =============================================================================
// spanner_tool.scad
// Two-pin spanner cap-swap tool.
//
// Compact keyring / crush tool. One end mates with the front-cap two-pin
// recess; the other end mates with the back-cap bezel recess. The operator
// seats the pins, pushes axially to compress the O-ring and clear the
// child-lock teeth, then twists to release the bayonet.
// =============================================================================

include <params.scad>

module crush_pad() {
    hull() {
            translate([-TOOL_LEN / 2 + 12.0, 0, 0])
                cylinder(h = TOOL_T, r = TOOL_W / 2);
        translate([ TOOL_LEN / 2 - 12.0, 0, 0])
            cylinder(h = TOOL_T, r = TOOL_W / 2);
    }
}

module grip_ridges() {
    for (x = [-8, -5.5, -3, 3, 5.5, 8])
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

            // Front-cap pin head, left end.
            translate([-TOOL_LEN / 2 + 12.0, 0, 0])
                cylinder(h = TOOL_T, d = FRONT_PIN_PCD + 6.0);
            translate([-TOOL_LEN / 2 + 12.0, 0, 0])
                pin_pair(FRONT_PIN_PCD, PIN_D - PIN_CLEAR);

            // Back-cap pin head, right end.
            translate([ TOOL_LEN / 2 - 12.0, 0, 0])
                cylinder(h = TOOL_T, d = BACK_PIN_PCD + 5.0);
            translate([ TOOL_LEN / 2 - 12.0, 0, 0])
                pin_pair(BACK_PIN_PCD, BACK_PIN_D - PIN_CLEAR);
        }

        // Keyring hole through the crush body.
        translate([0, 0, -0.1])
            cylinder(h = TOOL_T + 0.3, d = KEYRING_HOLE_D);

        // Lightening scallops so the tool stays compact on a keyring.
        for (s = [-1, 1])
            translate([0, s * (TOOL_W / 2 + 2.4), -0.1])
                cylinder(h = TOOL_T + 0.3, r = 3.4);
    }
}

if (is_undef(HOUSING_ASSEMBLY))
    spanner_tool();
