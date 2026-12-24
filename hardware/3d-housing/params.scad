// =============================================================================
// params.scad
// Parametric dimensions for Warwick Cox's 28-millimetre dual-button
// virtual fencing ear tag housing.
//
// Units: millimetres.
// Coordinate convention used by the part files:
//   +Z  = back / solar side
//   -Z  = front / primary-cell side
//   XY  = plane of the ear
//
// Toggle the options below, then re-render the part or assembly file.
// =============================================================================

// -----------------------------------------------------------------------------
// User options
// -----------------------------------------------------------------------------

// Animal class sets the through-ear span of the permanent centre stud.
//   "lamb"   -> 11.0 mm span, and forces the 26 mm lamb button unless overridden
//   "sheep"  -> 11.0 mm span, 28 mm button
//   "cattle" -> 13.0 mm span, 28 mm button, and typically USE_CR2477 = true
ANIMAL_CLASS = "sheep";

// 26 mm lamb / sheep button. Default is the published 28 mm concept size.
USE_LAMB_SIZE = false;

// Primary coin cell in the front cap.
//   false -> CR2450, 24.5 mm x 5.0 mm, sheep / lamb baseline
//   true  -> CR2477, 24.5 mm x 7.7 mm, cattle high-capacity cell
USE_CR2477 = false;

// Mesh quality. 48 is a good compromise for Stereolithography (STL) export.
// Raise to 72 for a smoother preview render.
$fn = 48;

// -----------------------------------------------------------------------------
// Derived size class
// -----------------------------------------------------------------------------

LAMB_BUTTON = USE_LAMB_SIZE || (ANIMAL_CLASS == "lamb");
CATTLE_SPAN = (ANIMAL_CLASS == "cattle");

// Published concept outer diameter is 28 mm. Lamb toggle uses 26 mm.
TAG_OD = LAMB_BUTTON ? 26.0 : 28.0;
TAG_R  = TAG_OD / 2;

// Through-ear tissue span between the two stud flanges.
EAR_SPAN = CATTLE_SPAN ? 13.0 : 11.0;

// -----------------------------------------------------------------------------
// Permanent centre stud
// -----------------------------------------------------------------------------

STUD_OD = 4.5;                 // smooth rounded shaft outer diameter
STUD_R  = STUD_OD / 2;
STUD_WIRE_BORE = 1.6;          // protected path for the front/back interconnect
FLANGE_T = 1.40;               // ear-side flange thickness
FLANGE_FILLET = 0.45;          // comfort radius where the shaft meets the flange

// Flange must land the silicone O-ring. 28 mm tag uses a 22 mm inner diameter
// O-ring (25 mm outer diameter). 26 mm tag uses a scaled 18 mm inner diameter
// O-ring so the outer wall stays printable.
ORING_ID = LAMB_BUTTON ? 18.0 : 22.0;
ORING_CS = 1.5;
ORING_IR = ORING_ID / 2;
ORING_OR = ORING_IR + ORING_CS;
ORING_MEAN_R = ORING_IR + ORING_CS / 2;

FLANGE_OD = LAMB_BUTTON ? 22.4 : 25.6;
FLANGE_R  = FLANGE_OD / 2;

// Bayonet hub on each end of the stud.
HUB_OD = LAMB_BUTTON ? 12.2 : 13.2;
HUB_R  = HUB_OD / 2;
HUB_LEN = 4.00;
HUB_CHAMFER = 0.35;

LUG_COUNT = 3;
LUG_RADIAL = 1.10;             // lug protrusion beyond the hub
LUG_OUTER_R = HUB_R + LUG_RADIAL;
LUG_THICK = 1.15;
LUG_ANGLE = 22;                // degrees of lug width
BAYONET_TURN = 32;             // degrees of twist to lock
MATE_CLEARANCE = 0.22;         // radial / axial print clearance

// Push-to-unlock child-lock teeth. These sit inside the O-ring so the
// elastomer is both the waterproof seal and the axial return spring.
// Radii are kept outside the hub well and inside the O-ring land.
TOOTH_COUNT = 12;
TOOTH_INNER_R = LAMB_BUTTON ? 8.15 : 8.55;
TOOTH_OUTER_R = ORING_IR - 0.70;
TOOTH_H = 0.50;
TOOTH_ANGLE = 12;
UNLOCK_TRAVEL = 0.65;          // axial push that clears the teeth

// -----------------------------------------------------------------------------
// Silicone O-ring gland (face seal on each cap)
// Locked squeeze is about 0.32 mm on a 1.5 mm cord (~21 percent).
// The service push adds UNLOCK_TRAVEL, then the O-ring returns the cap.
// -----------------------------------------------------------------------------

GLAND_W = 1.90;
GLAND_D = 1.22;
GLAND_INNER_R = ORING_MEAN_R - GLAND_W / 2;
GLAND_OUTER_R = ORING_MEAN_R + GLAND_W / 2;

// -----------------------------------------------------------------------------
// Coin cells, Printed Circuit Board (PCB), and solar panel
// -----------------------------------------------------------------------------

CR2450_D = 24.5;
CR2450_H = 5.0;
CR2477_D = 24.5;
CR2477_H = 7.7;

PRIMARY_D = USE_CR2477 ? CR2477_D : CR2450_D;
PRIMARY_H = USE_CR2477 ? CR2477_H : CR2450_H;
PRIMARY_NAME = USE_CR2477 ? "CR2477" : "CR2450";

// Rechargeable lithium coin cell in the back cap. LIR2450-class envelope.
RECHARGE_D = 24.5;
RECHARGE_H = 5.0;

PCB_D = 24.0;
PCB_T = 1.20;

SOLAR_D = 25.0;
SOLAR_DOME_H = 1.80;

// Pockets add print clearance. On the 26 mm lamb button the 24.5 mm cell
// leaves a thin wall; the 28 mm button is the recommended nylon print size.
CELL_CLEAR_D = 0.30;
PCB_CLEAR_D = 0.30;
SOLAR_CLEAR_D = 0.20;

PRIMARY_POCKET_D = min(PRIMARY_D + CELL_CLEAR_D, TAG_OD - 1.40);
RECHARGE_POCKET_D = min(RECHARGE_D + CELL_CLEAR_D, TAG_OD - 1.40);
PCB_POCKET_D = min(PCB_D + PCB_CLEAR_D, TAG_OD - 1.60);
// 25 mm dome on a 28 mm cap leaves a 1.5 mm bezel. The pocket is 24.8 mm so
// the epoxy dome seats on a thin retaining lip and the bezel can still take
// the two-pin recess.
SOLAR_POCKET_D = min(SOLAR_D - 0.60, TAG_OD - 3.60);
SOLAR_POCKET_DEPTH = 1.70;

// -----------------------------------------------------------------------------
// Two-pin spanner recesses
// Front cap: pins on the outer face.
// Back cap: pins around the solar bezel.
// -----------------------------------------------------------------------------

PIN_D = 1.60;
PIN_R = PIN_D / 2;
PIN_DEPTH = 0.80;
PIN_CLEAR = 0.12;
BACK_PIN_D = 1.20;

FRONT_PIN_PCD = LAMB_BUTTON ? 16.0 : 18.0;
BACK_PIN_PCD  = LAMB_BUTTON ? 23.4 : 26.2;

// -----------------------------------------------------------------------------
// Cap stack heights
// Local cap coordinates: outer face at Z = 0, inner mating face at Z = height.
// -----------------------------------------------------------------------------

FRONT_FACE_T = 2.00;
BACK_FACE_T  = 2.10;
SHELF_T = 1.20;
HUB_WELL_DEPTH = HUB_LEN + UNLOCK_TRAVEL + 0.20;

FRONT_CELL_H = PRIMARY_H + 0.30;
BACK_PCB_H = PCB_T + 0.20;
BACK_CELL_H = RECHARGE_H + 0.30;

FRONT_CAP_H = FRONT_FACE_T + FRONT_CELL_H + SHELF_T + HUB_WELL_DEPTH;
BACK_CAP_H  = BACK_FACE_T + BACK_PCB_H + BACK_CELL_H + SHELF_T + HUB_WELL_DEPTH;

CAP_FILLET = 0.55;
CONTACT_WINDOW_D = 6.0;

// Hub well inner diameter, with print clearance around the bayonet lugs.
// Kept smaller than TOOTH_INNER_R so the child-lock pockets stay intact.
HUB_WELL_D = 2 * (LUG_OUTER_R + MATE_CLEARANCE);
HUB_WELL_R = HUB_WELL_D / 2;

// -----------------------------------------------------------------------------
// Two-pin spanner tool
// -----------------------------------------------------------------------------

TOOL_LEN = 62.0;
TOOL_W = 16.0;
TOOL_T = 6.2;
TOOL_PIN_H = 1.70;
KEYRING_HOLE_D = 5.2;

// -----------------------------------------------------------------------------
// Shared geometry helpers
// -----------------------------------------------------------------------------

module rounded_cylinder(od, h, fillet) {
    r = od / 2;
    f = min(fillet, h / 2 - 0.05, r - 0.05);
    rotate_extrude(convexity = 4)
        hull() {
            translate([0, 0]) square([0.01, h]);
            translate([r - f, f]) circle(r = f);
            translate([r - f, h - f]) circle(r = f);
            translate([0, f]) square([r - f, h - 2 * f]);
        }
}

module polar_ring(count, radius) {
    for (i = [0 : count - 1])
        rotate([0, 0, i * 360 / count])
            translate([radius, 0, 0])
                children();
}

// Child-lock tooth, pointing +Z, centred on +X.
module lock_tooth() {
    hull() {
        translate([TOOTH_INNER_R, 0, 0])
            cylinder(h = TOOTH_H, r = 0.35);
        translate([TOOTH_OUTER_R, 0, 0])
            cylinder(h = TOOTH_H, r = 0.35);
        rotate([0, 0, TOOTH_ANGLE / 2])
            translate([(TOOTH_INNER_R + TOOTH_OUTER_R) / 2, 0, 0])
                cylinder(h = TOOTH_H, r = 0.45);
        rotate([0, 0, -TOOTH_ANGLE / 2])
            translate([(TOOTH_INNER_R + TOOTH_OUTER_R) / 2, 0, 0])
                cylinder(h = TOOTH_H, r = 0.45);
    }
}

module lock_tooth_ring() {
    for (i = [0 : TOOTH_COUNT - 1])
        rotate([0, 0, i * 360 / TOOTH_COUNT])
            lock_tooth();
}

// Matching pocket, slightly larger than the tooth.
module lock_pocket() {
    scale([1.08, 1.12, 1.0])
        translate([0, 0, -0.02])
            hull() {
                translate([TOOTH_INNER_R, 0, 0])
                    cylinder(h = TOOTH_H + 0.12, r = 0.42);
                translate([TOOTH_OUTER_R, 0, 0])
                    cylinder(h = TOOTH_H + 0.12, r = 0.42);
                rotate([0, 0, TOOTH_ANGLE / 2])
                    translate([(TOOTH_INNER_R + TOOTH_OUTER_R) / 2, 0, 0])
                        cylinder(h = TOOTH_H + 0.12, r = 0.52);
                rotate([0, 0, -TOOTH_ANGLE / 2])
                    translate([(TOOTH_INNER_R + TOOTH_OUTER_R) / 2, 0, 0])
                        cylinder(h = TOOTH_H + 0.12, r = 0.52);
            }
}

module lock_pocket_ring() {
    for (i = [0 : TOOTH_COUNT - 1])
        rotate([0, 0, i * 360 / TOOTH_COUNT])
            lock_pocket();
}

// Bayonet lug on the stud hub, centred on +X, sitting near the hub tip.
module bayonet_lug() {
    translate([HUB_R - 0.15, 0, 0])
        hull() {
            cylinder(h = LUG_THICK, r = 0.40);
            translate([LUG_RADIAL + 0.10, 0, 0])
                cylinder(h = LUG_THICK, r = 0.40);
            rotate([0, 0, LUG_ANGLE / 2])
                translate([LUG_RADIAL * 0.55, 0, 0])
                    cylinder(h = LUG_THICK, r = 0.45);
            rotate([0, 0, -LUG_ANGLE / 2])
                translate([LUG_RADIAL * 0.55, 0, 0])
                    cylinder(h = LUG_THICK, r = 0.45);
        }
}

module bayonet_lug_set() {
    for (i = [0 : LUG_COUNT - 1])
        rotate([0, 0, i * 360 / LUG_COUNT])
            bayonet_lug();
}

// Face-seal O-ring gland cut into a cap inner face.
module oring_gland_cut() {
    translate([0, 0, -0.01])
        difference() {
            cylinder(h = GLAND_D + 0.01, r = GLAND_OUTER_R);
            translate([0, 0, -0.01])
                cylinder(h = GLAND_D + 0.04, r = GLAND_INNER_R);
        }
}

module two_pin_recess(pcd, pin_d = PIN_D) {
    for (a = [0, 180])
        rotate([0, 0, a])
            translate([pcd / 2, 0, -0.01])
                cylinder(h = PIN_DEPTH + 0.01, d = pin_d);
}

// Bayonet female track cut into a cap hub well.
// The cap is drawn with its inner mating face at Z = cap_h.
// Each station has an axial entry from the inner face and a short
// circumferential lock track at the lug height.
module bayonet_slot_cut(cap_h) {
    slot_h = LUG_THICK + 2 * MATE_CLEARANCE;
    slot_outer_r = LUG_OUTER_R + MATE_CLEARANCE + 0.15;
    entry_depth = HUB_WELL_DEPTH + 0.15;
    track_z = cap_h - HUB_LEN + 0.45;

    // Axial entry, centred on +X, opening at the inner face.
    translate([HUB_R - 0.25, -(LUG_RADIAL + 0.70) / 2, cap_h - entry_depth])
        cube([slot_outer_r - HUB_R + 0.35, LUG_RADIAL + 0.70, entry_depth + 0.05]);

    // Circumferential lock track.
    rotate([0, 0, -2])
        rotate_extrude(angle = BAYONET_TURN + LUG_ANGLE + 4, convexity = 4)
            translate([HUB_R - 0.15, track_z])
                square([slot_outer_r - HUB_R + 0.25, slot_h]);
}

module bayonet_slot_set(cap_h) {
    for (i = [0 : LUG_COUNT - 1])
        rotate([0, 0, i * 360 / LUG_COUNT])
            bayonet_slot_cut(cap_h);
}
