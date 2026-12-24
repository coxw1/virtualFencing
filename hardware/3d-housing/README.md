# 28-millimetre dual-button ear tag housing

Parametric Computer-Aided Design (CAD) sources for Warwick Cox's compact dual-button virtual fencing ear tag. The printable parts are a permanent through-ear centre stud, a front backup-battery cap, a back solar and electronics cap, and a two-pin spanner cap-swap tool.

These files are prototype housings for fit checks. They follow the published 28-millimetre dual-button architecture: removable caps, push-to-unlock child-lock teeth, a dual-role silicone O-ring, and a shallow two-pin service recess.

## Files

| File | Purpose |
| --- | --- |
| `params.scad` | Shared dimensions and feature toggles |
| `stud.scad` | Permanent through-ear centre stud |
| `front_cap.scad` | Front primary-cell cap |
| `back_solar_cap.scad` | Back solar, Printed Circuit Board (PCB), and rechargeable-cell cap |
| `spanner_tool.scad` | Two-pin keyring / crush tool |
| `assembly.scad` | Assembled and exploded views |
| `stl/` | Printable Stereolithography (STL) exports |
| `preview-exploded.png` | Exploded assembly preview |
| `render.sh` | Rebuilds the STL files and the exploded preview |

Open any part file in OpenSCAD, or render from this directory:

```bash
openscad -o stl/front_cap.stl front_cap.scad
openscad assembly.scad
./render.sh
```

In `assembly.scad`, set `VIEW` to `"assembled"`, `"exploded"`, or `"both"`.

## Default envelope

The published concept size is a 28 mm outer diameter button. Default options in `params.scad`:

| Option | Default | Effect |
| --- | --- | --- |
| `ANIMAL_CLASS` | `"sheep"` | `"lamb"` or `"sheep"` use an 11.0 mm ear span; `"cattle"` uses 13.0 mm |
| `USE_LAMB_SIZE` | `false` | `true` switches the button to 26 mm outer diameter |
| `USE_CR2477` | `false` | `false` fits a CR2450 cell; `true` fits a CR2477 cell |

Sheep / lamb baseline: 28 mm button, CR2450 front cell, 11 mm stud span.  
Cattle baseline: 28 mm button, CR2477 front cell, 13 mm stud span. Set both `ANIMAL_CLASS = "cattle"` and `USE_CR2477 = true`.

The 26 mm lamb toggle is included for a smaller button. A 24.5 mm coin cell leaves a thin wall in a 26 mm cap, so the 28 mm button is the recommended size for nylon test prints.

## Centre stud

The stud stays in the ear after the first fit. Later cap swaps do not need a new piercing.

| Feature | Dimension |
| --- | --- |
| Shaft outer diameter | 4.5 mm, smooth cylinder with flange fillets |
| Sheep / lamb ear span | 11.0 mm between the flange inner faces |
| Cattle ear span | 13.0 mm between the flange inner faces |
| Flange outer diameter | 25.6 mm on the 28 mm button; 22.4 mm on the 26 mm button |
| Flange thickness | 1.40 mm |
| Interconnect bore | 1.6 mm through the shaft |
| Bayonet | 3 lugs on each hub, 32 degree lock twist |
| Child-lock teeth | 12 teeth per end, 0.50 mm tall, inside the O-ring land |

Each hub carries bayonet lugs and a ring of child-lock teeth. The matching cap must be pushed toward the ear, twisted, and then released so the teeth drop into their pockets.

## Front backup-battery cap

| Feature | Dimension |
| --- | --- |
| Outer diameter | 28.0 mm default; 26.0 mm with `USE_LAMB_SIZE = true` |
| CR2450 pocket | 24.5 mm x 5.0 mm cell, plus 0.30 mm diametral clearance and 0.30 mm height clearance |
| CR2477 pocket | 24.5 mm x 7.7 mm cell, selected by `USE_CR2477 = true` |
| Outer face | 2.00 mm, with a shallow two-pin recess |
| Two-pin recess | 1.60 mm holes on an 18.0 mm pitch-circle diameter, 0.80 mm deep |
| Assembled cap height | about 13.4 mm for CR2450; about 16.1 mm for CR2477 |

The primary cell sits in the outer pocket. A contact window opens through the shelf into the hub well so a spring contact or short flex can meet the stud interconnect.

## Back solar and electronics cap

| Feature | Dimension |
| --- | --- |
| Outer diameter | 28.0 mm default; 26.0 mm with the lamb toggle |
| Printed Circuit Board (PCB) well | 24.0 mm circular board, 1.20 mm thick envelope |
| Rechargeable cell well | 24.5 mm x 5.0 mm lithium coin-cell envelope |
| Solar pocket | sized for a 25 mm epoxy-dome panel; pocket diameter 24.4 mm so the dome seats on a thin retaining lip |
| Solar pocket depth | 1.70 mm |
| Two-pin recess | 1.20 mm holes on a 26.2 mm pitch-circle diameter, around the solar bezel |
| Assembled cap height | about 14.9 mm |

The back cap keeps the Printed Circuit Board (PCB) and rechargeable cell as one serviceable stack. The solar face points outward when the tag is worn.

## Silicone O-ring

The same O-ring is the waterproof joint seal and the axial return spring for the child-lock teeth. The tooth pockets sit inside the gland, so mud and wool cannot reach the lock without first passing the seal.

| Button | O-ring | Gland |
| --- | --- | --- |
| 28 mm | 22.0 mm inner diameter x 1.5 mm cross-section | 1.90 mm wide x 1.22 mm deep |
| 26 mm | 18.0 mm inner diameter x 1.5 mm cross-section | same gland section, scaled land |

On the 28 mm button the 22 mm x 1.5 mm cord has a 25.0 mm outer diameter. Locked squeeze is about 0.28 mm, roughly 19 percent of the 1.5 mm section. The service push is 0.65 mm, enough to clear the 0.50 mm teeth. After the operator releases the tool, the O-ring returns the cap and the teeth re-engage.

Use a silicone O-ring. Fit one ring on each cap before locking the cap onto the stud.

## Two-pin spanner tool

The tool is a compact keyring / crush body with a 5.2 mm keyring hole.

- Left head: two 1.48 mm pins on the 18.0 mm front-cap pitch
- Right head: two 1.08 mm pins on the 26.2 mm back-cap pitch

To open a cap: seat the matching pins, push axially to compress the O-ring and clear the teeth, then twist about 32 degrees and lift the cap off. To close a cap: reverse the twist while holding the push, then release so the O-ring returns the teeth to the locked position.

## Print notes

Keep walls near or above 1.2 mm where the service bureau allows it. The 28 mm caps meet that target around the cell pockets. The 26 mm lamb caps are tighter and are better treated as resin fit-check parts.

Suggested prototype process:

1. Stereolithography (SLA) resin for a first fit and visual check.
2. Nylon, either Selective Laser Sintering (SLS) or Multi Jet Fusion (MJF), for a tougher yard-handling sample.

Print the caps with the outer face down when the bureau allows it, so the two-pin face stays clean. Print the stud upright. Print the tool flat.

A full set is four small parts: stud, front cap, back cap, and tool. At current bureau pricing that set is typically around 10 United States Dollars (USD) before shipping, which is the intended test-print budget. Australian Dollars (AUD) totals depend on the exchange rate and freight on the day of the order.

## Upload to JLCPCB / JLC3DP

JLCPCB quotes 3D prints through its JLC3DP service.

1. Create or sign in to a JLCPCB account.
2. Open the 3D printing quote page at [https://jlc3dp.com/3d-printing-quote](https://jlc3dp.com/3d-printing-quote).
3. Upload one STL per part from `hardware/3d-housing/stl/`. Each file must contain a single solid. STL is the recommended format.
4. Choose Stereolithography (SLA) resin for the first ~$10 fit check, or nylon if you want a tougher handling sample.
5. Leave units in millimetres. Confirm the quoted size is about 28 mm across the caps, not 28 inches.
6. Review the automatic wall-thickness check. If a 26 mm lamb cap is flagged, switch that order back to the 28 mm files.
7. Add the parts to the cart, submit the order, and wait for the engineering review email.
8. Pay from order history after the review is approved.

## Upload to PCBWay

1. Open the PCBWay 3D printing quote page at [https://www.pcbway.com/rapid-prototyping/3d-printing/](https://www.pcbway.com/rapid-prototyping/3d-printing/).
2. Upload the STL files one part at a time. Do not upload a ZIP of mixed solids.
3. Select Stereolithography (SLA) resin or Selective Laser Sintering (SLS) nylon.
4. Set quantity to 1 for a first article, unless you want a spare front cap.
5. Confirm millimetre units, then submit the request.
6. Wait for the review email, then pay and track the build.

## Service sequence after the prints arrive

1. Fit the permanent stud through the ear so the two flanges sit on either side of the tissue.
2. Place the Printed Circuit Board (PCB) and rechargeable cell in the back cap, seat the solar dome, and fit the back O-ring.
3. Place the CR2450 or CR2477 cell in the front cap and fit the front O-ring.
4. Lock each cap onto its hub with the two-pin tool.
5. To change a cell later, unlock with the tool. The stud stays in the ear.

## Parametric rebuild examples

```bash
# Cattle span and CR2477 front cap
openscad -D 'ANIMAL_CLASS="cattle"' -D 'USE_CR2477=true' -o stl/front_cap_cr2477.stl front_cap.scad
openscad -D 'ANIMAL_CLASS="cattle"' -o stl/stud_cattle.stl stud.scad

# 26 mm lamb button
openscad -D 'USE_LAMB_SIZE=true' -D 'ANIMAL_CLASS="lamb"' -o stl/front_cap_lamb.stl front_cap.scad
```
