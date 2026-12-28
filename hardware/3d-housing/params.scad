// =============================================================================
// params.scad
// Parametric dimensions for Warwick Cox's 4-part hollow-core donut-stud
// virtual fencing ear tag housing.
//
// Units: millimetres.
// World convention used by assembly.scad:
//   +Z  = back / solar side
//   -Z  = front / battery side
//   XY  = plane of the ear
//
// Toggle the options below, then re-render the part or assembly file.
// =============================================================================

// -----------------------------------------------------------------------------
// User options
// -----------------------------------------------------------------------------

// Animal class sets the through-ear span between the two permanent donuts.
//   "lamb" / "sheep" -> 11.0 mm
//   "cattle"         -> 13.0 mm, and typically USE_CR2477 = true
ANIMAL_CLASS = "sheep";

// Primary coin cell in Part 4.
//   false -> CR2450, 24.5 mm x 5.0 mm
//   true  -> CR2477, 24.5 mm x 7.7 mm cattle variant
USE_CR2477 = false;

// Mesh quality. 48 is a good compromise for Standard Triangle Language (STL)
// export. Raise to 72 for a smoother preview render.
$fn = 48;

// -----------------------------------------------------------------------------
// Derived size class
// -----------------------------------------------------------------------------

CATTLE_SPAN = (ANIMAL_CLASS == "cattle");
EAR_SPAN = CATTLE_SPAN ? 13.0 : 11.0;

// -----------------------------------------------------------------------------
// Permanent donut studs, Parts 2 and 3
// -----------------------------------------------------------------------------

DONUT_OD = 30.0;
DONUT_R  = DONUT_OD / 2;
CUP_ID   = 26.4;               // Part 1 / Part 4 nest flush in this recess
CUP_R    = CUP_ID / 2;
BORE_D   = 12.0;               // open hollow centre, top of the 10-12 mm range
BORE_R   = BORE_D / 2;
DONUT_FLOOR_T = 4.80;          // blind sockets plus contact-pad pockets on the cup floor
DONUT_FILLET = 0.45;

// Pentagon of contacts, spring pins, spikes, and sockets.
PENT_COUNT = 5;
PENT_R = 8.40;
PENT_PHASE = 18;               // degrees, keeps a flat toward +X

PAD_D = 2.40;                  // flush metallic contact-pad pocket
PAD_DEPTH = 0.45;
SPRING_PIN_D = 1.30;
SPRING_PIN_DEPTH = 1.45;

// One-way barbed spikes and matching receiver sockets.
SPIKE_D = 1.50;
SPIKE_R = SPIKE_D / 2;
BARB_D = 2.15;
BARB_H = 1.10;
SPIKE_TIP_H = 1.00;
SOCKET_ENTRY_D = 2.45;         // lets the 2.15 mm barb enter the printed socket
SOCKET_THROAT_D = 2.05;        // 0.10 mm diametral snap interference behind the barb
SOCKET_CHAMBER_D = 2.50;
SOCKET_LIP_D = 2.05;
SOCKET_DEPTH = 3.70;
SOCKET_THROAT_Z = 0.90;
SOCKET_CHAMBER_Z = 1.25;
SPIKE_ROOT_EMBED = 0.40;

// Seat the barb in the chamber, just past the snap throat.
SPIKE_LEN = EAR_SPAN + SOCKET_CHAMBER_Z + SPIKE_TIP_H + BARB_H + 0.12;

// -----------------------------------------------------------------------------
// Service modules, Parts 1 and 4
// -----------------------------------------------------------------------------

MODULE_OD = 26.0;
MODULE_R  = MODULE_OD / 2;
MODULE_FILLET = 0.40;
MODULE_FIT = 0.20;             // radial clearance inside the 26.4 mm cup

SOLAR_D = 24.0;
SOLAR_POCKET_D = 23.6;
SOLAR_POCKET_DEPTH = 1.50;
SOLAR_DOME_H = 1.60;

// Small rechargeable lithium cell in Part 1.
RECHARGE_D = 12.0;
RECHARGE_H = 3.00;
RECHARGE_POCKET_D = 12.30;
RECHARGE_POCKET_H = 3.20;

PCB_D = 23.0;                  // 22-24 mm circular Printed Circuit Board (PCB)
PCB_T = 1.20;
PCB_POCKET_D = 23.20;
PCB_POCKET_H = 1.40;

CR2450_D = 24.5;
CR2450_H = 5.0;
CR2477_D = 24.5;
CR2477_H = 7.7;
PRIMARY_D = USE_CR2477 ? CR2477_D : CR2450_D;
PRIMARY_H = USE_CR2477 ? CR2477_H : CR2450_H;
PRIMARY_NAME = USE_CR2477 ? "CR2477" : "CR2450";
PRIMARY_POCKET_D = 24.80;
PRIMARY_POCKET_H = PRIMARY_H + 0.30;

PART1_FACE_T = 2.20;           // solar recess floor stays closed
PART1_SHELF_T = 2.60;          // spring-pin and O-ring cuts stay above the Printed Circuit Board (PCB) pocket
PART1_H = PART1_FACE_T + RECHARGE_POCKET_H + PCB_POCKET_H + PART1_SHELF_T;
PART4_FACE_T = 2.00;
PART4_SHELF_T = 4.20;          // shaft insert, lock track, spring pins, and O-ring stay above the coin cell
PART4_H = PART4_FACE_T + PRIMARY_POCKET_H + PART4_SHELF_T;

// Cup rims are tall enough for the matching module to nest flush.
PART2_RIM_H = PART1_H;
PART3_RIM_H = PART4_H;
PART2_H = DONUT_FLOOR_T + PART2_RIM_H;
PART3_H = DONUT_FLOOR_T + PART3_RIM_H;

// -----------------------------------------------------------------------------
// Central push-and-twist bayonet
// The male shaft on Part 1 and the female sleeve on Part 4 pass through the
// 12 mm bores of Parts 2 and 3 and lock to each other.
// -----------------------------------------------------------------------------

SHAFT_D = 7.20;
SHAFT_R = SHAFT_D / 2;
SHAFT_BORE_D = 2.20;           // backup-power conductor path
LUG_COUNT = 3;
LUG_RADIAL = 0.85;
LUG_OUTER_R = SHAFT_R + LUG_RADIAL;
LUG_THICK = 1.10;
LUG_ANGLE = 24;
BAYONET_TURN = 34;
MATE_CLEARANCE = 0.22;

SLEEVE_ID = 2 * (LUG_OUTER_R + MATE_CLEARANCE);
SLEEVE_OD = 10.80;
SLEEVE_OR = SLEEVE_OD / 2;
SLEEVE_IR = SLEEVE_ID / 2;

// The sleeve reaches from Part 4 almost to Part 1. The shaft slides inside it
// and stops in the Part 4 shelf, above the coin cell, where the lugs lock.
SHAFT_INSERT = 3.00;
SLEEVE_END_CLEARANCE = 0.50;
SHAFT_LEN = DONUT_FLOOR_T + EAR_SPAN + DONUT_FLOOR_T + SHAFT_INSERT;
SLEEVE_LEN = DONUT_FLOOR_T + EAR_SPAN + DONUT_FLOOR_T - SLEEVE_END_CLEARANCE;
LUG_FROM_TIP = 0.40;
LOCK_Z_FROM_INNER = SHAFT_INSERT - LUG_FROM_TIP;

// -----------------------------------------------------------------------------
// Silicone O-ring glands on the module inner faces
// -----------------------------------------------------------------------------

ORING_ID = 20.0;
ORING_CS = 1.50;
ORING_IR = ORING_ID / 2;
ORING_MEAN_R = ORING_IR + ORING_CS / 2;
GLAND_W = 1.85;
GLAND_D = 1.18;
GLAND_INNER_R = ORING_MEAN_R - GLAND_W / 2;
GLAND_OUTER_R = ORING_MEAN_R + GLAND_W / 2;

// -----------------------------------------------------------------------------
// Two-pin spanner
// -----------------------------------------------------------------------------

PIN_D = 1.60;
PIN_DEPTH = 1.00;
PIN_CLEAR = 0.12;
FRONT_PIN_PCD = 16.0;

TOOL_LEN = 52.0;
TOOL_W = 16.0;
TOOL_T = 6.2;
TOOL_PIN_H = 1.70;
KEYRING_HOLE_D = 5.2;

// -----------------------------------------------------------------------------
// Shared helpers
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

module pentagon_ring(radius = PENT_R) {
    for (i = [0 : PENT_COUNT - 1])
        rotate([0, 0, PENT_PHASE + i * 360 / PENT_COUNT])
            translate([radius, 0, 0])
                children();
}

module oring_gland_cut() {
    // Direct annular cut. A nested cylinder difference left a loose shell in the mesh.
    rotate_extrude(convexity = 4)
        translate([GLAND_INNER_R, -0.02])
            square([GLAND_W, GLAND_D + 0.02]);
}

module two_pin_recess(pcd = FRONT_PIN_PCD, pin_d = PIN_D) {
    for (a = [0, 180])
        rotate([0, 0, a])
            translate([pcd / 2, 0, -0.01])
                cylinder(h = PIN_DEPTH + 0.01, d = pin_d);
}

// Male bayonet lug, centred on +X.
module bayonet_lug() {
    translate([SHAFT_R - 0.12, 0, 0])
        hull() {
            cylinder(h = LUG_THICK, r = 0.32);
            translate([LUG_RADIAL + 0.08, 0, 0])
                cylinder(h = LUG_THICK, r = 0.32);
            rotate([0, 0, LUG_ANGLE / 2])
                translate([LUG_RADIAL * 0.50, 0, 0])
                    cylinder(h = LUG_THICK, r = 0.36);
            rotate([0, 0, -LUG_ANGLE / 2])
                translate([LUG_RADIAL * 0.50, 0, 0])
                    cylinder(h = LUG_THICK, r = 0.36);
        }
}

module bayonet_lug_set() {
    for (i = [0 : LUG_COUNT - 1])
        rotate([0, 0, i * 360 / LUG_COUNT])
            bayonet_lug();
}

// Printable prototype one-way spike, pointing -Z from the ear face.
module barbed_spike() {
    union() {
        translate([0, 0, -SPIKE_LEN + SPIKE_TIP_H + BARB_H])
            cylinder(h = SPIKE_LEN - SPIKE_TIP_H - BARB_H + SPIKE_ROOT_EMBED, d = SPIKE_D);
        translate([0, 0, -SPIKE_LEN + SPIKE_TIP_H])
            cylinder(h = BARB_H, d1 = SPIKE_D, d2 = BARB_D);
        translate([0, 0, -SPIKE_LEN])
            cylinder(h = SPIKE_TIP_H, d1 = 0.35, d2 = SPIKE_D);
    }
}

// Female one-way receiver, opening on the ear face at Z = 0 and running +Z.
// The barb passes the throat and sits in the wider chamber, so the ring cannot pull back off.
module snap_socket_cut() {
    translate([0, 0, -0.02])
        cylinder(h = 0.55, d1 = SOCKET_ENTRY_D + 0.30, d2 = SOCKET_ENTRY_D);
    translate([0, 0, 0.40])
        cylinder(h = SOCKET_THROAT_Z - 0.40, d = SOCKET_ENTRY_D);
    translate([0, 0, SOCKET_THROAT_Z])
        cylinder(h = SOCKET_CHAMBER_Z - SOCKET_THROAT_Z, d = SOCKET_THROAT_D);
    translate([0, 0, SOCKET_CHAMBER_Z])
        cylinder(h = SOCKET_DEPTH - SOCKET_CHAMBER_Z, d = SOCKET_CHAMBER_D);
}
