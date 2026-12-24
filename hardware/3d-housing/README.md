# Hollow-core donut-stud ear tag housing

Parametric Computer-Aided Design (CAD) sources for Warwick Cox's approved 4-part hollow-core donut-stud virtual fencing ear tag. Two permanent 30 mm polymer rings stay on the ear. Two 26 mm service modules nest flush inside the raised cup rims and lock to each other through the open centre bore.

These files are prototype housings for fit checks.

## Files

| File | Purpose |
| --- | --- |
| `params.scad` | Shared dimensions and feature toggles |
| `back_solar_module.scad` | Part 1, back solar module |
| `male_back_donut.scad` | Part 2, male back donut stud |
| `female_front_donut.scad` | Part 3, female front donut stud |
| `front_battery_module.scad` | Part 4, front battery module |
| `spanner_tool.scad` | Two-pin twist tool |
| `assembly.scad` | Assembled, exploded, front, and back views |
| `stl/` | Printable Standard Triangle Language (STL) exports, including CR2477 and cattle variants |
| `preview-exploded.png` | Exploded assembly preview |
| `preview-front.png` | Front battery face |
| `preview-back.png` | Back solar face |
| `render.sh` | Rebuilds the STL files and preview images |

```bash
openscad assembly.scad
./render.sh
```

In `assembly.scad`, set `VIEW` to `"assembled"`, `"exploded"`, `"front"`, `"back"`, or `"both"`.

## Default options

| Option | Default | Effect |
| --- | --- | --- |
| `ANIMAL_CLASS` | `"sheep"` | `"lamb"` or `"sheep"` use an 11.0 mm ear span; `"cattle"` uses 13.0 mm |
| `USE_CR2477` | `false` | `false` fits a CR2450 cell; `true` fits a CR2477 cell and deepens the Part 3 cup |

## Architecture

The tag is four mechanical parts plus the spanner:

1. **Part 1 — Back Solar Module, 26 mm outer diameter.** Nests flush in the Part 2 cup. Outer to inner: about 24 mm dome-solar recess, small rechargeable lithium pocket, then a 23 mm circular Printed Circuit Board (PCB) shelf. The inner face carries the male push-and-twist bayonet shaft, five spring-pin pockets in a pentagon, and a silicone O-ring groove.
2. **Part 2 — Male Back Donut Stud, 30 mm outer diameter.** Permanent ear ring with a 26.4 mm cup recess and a 12 mm open centre bore. The cup floor has five contact-pad pockets. The ear face has five printable one-way barbed spikes.
3. **Part 3 — Female Front Donut Stud, 30 mm outer diameter.** Matching ring with the same cup, bore, and five contact-pad pockets. The ear face has five one-way snap-lock sockets that receive the Part 2 spikes.
4. **Part 4 — Front Battery Module, 26 mm outer diameter.** Nests flush in the Part 3 cup. Holds the primary coin cell, a female bayonet sleeve that reaches through both donut bores, an O-ring groove, and two outer-face spanner holes.

The bayonet shaft and sleeve pass through the hollow bores and lock to each other. The shaft enters the sleeve and the three lugs turn into lock tracks in the Part 4 shelf, above the coin cell. They do not clamp against the donut walls.

## Dimensions

| Feature | Dimension |
| --- | --- |
| Donut outer diameter | 30.0 mm |
| Cup recess | 26.4 mm |
| Centre bore | 12.0 mm |
| Module outer diameter | 26.0 mm |
| Sheep / lamb ear span | 11.0 mm |
| Cattle ear span | 13.0 mm |
| Pentagon radius | 8.40 mm, 5 stations |
| Contact-pad pocket | 2.40 mm diameter, 0.45 mm deep |
| Spring-pin pocket | 1.30 mm diameter, 1.45 mm deep |
| Spike shaft | 1.50 mm, barb 2.15 mm |
| Socket depth | 3.70 mm, blind in a 4.80 mm floor; 2.05 mm throat behind the barb |
| Solar recess | 23.6 mm pocket for a ~24 mm dome |
| Rechargeable pocket | 12.3 mm x 3.2 mm |
| Printed Circuit Board (PCB) shelf | 23.2 mm x 1.4 mm, under a 2.60 mm inner shelf |
| CR2450 pocket | 24.8 mm x 5.3 mm, with a 4.20 mm inner shelf |
| CR2477 pocket | 24.8 mm x 8.0 mm, with a 4.20 mm inner shelf |
| Bayonet shaft | 7.20 mm, 3 lugs, 34 degree lock twist, stops in the Part 4 shelf above the coin cell |
| Bayonet sleeve | 10.80 mm outer diameter, sized to clear the 12 mm bore |
| Spanner recess | two 1.60 mm holes on a 16.0 mm pitch, 1.00 mm deep |

A 24.5 mm coin cell in a 26 mm module leaves a thin side wall. Use the CR2450 stack for the first resin fit check, and treat nylon prints as handling samples that may need a slightly larger module if the bureau flags the wall.

## Electrical Muscle Stimulation (EMS) path

The five pin-and-socket pairs pierce the ear and also carry the Electrical Muscle Stimulation (EMS) pulse. Two of the five pairs form one electrical pole. The other three pairs form the return pole. The polymer donut body insulates the two poles from each other, so the pulse flows across the ear tissue between the poles rather than shorting through the housing.

The same pentagon also carries the module spring pins and the cup-floor contact pads. Part 1's hollow bayonet shaft carries the backup-power contacts from Part 4 through the centre bore.

## Silicone O-ring

Each service module has a face-seal groove near the outer edge of its inner face.

| Item | Dimension |
| --- | --- |
| O-ring | 20.0 mm inner diameter x 1.5 mm cross-section |
| Gland | 1.85 mm wide x 1.18 mm deep |

Fit one silicone ring on Part 1 and one on Part 4 before nesting the modules in the cups.

## Two-pin spanner

The tool is a compact keyring body with two matching heads. Each head has two 1.48 mm pins on the 16.0 mm Part 4 pitch. Seat the pins in the outer-face holes, keep the module seated, and twist about 34 degrees to lock or unlock the central bayonet.

## Print notes

1. Stereolithography (SLA) resin for a first fit and visual check.
2. Nylon, either Selective Laser Sintering (SLS) or Multi Jet Fusion (MJF), for a tougher handling sample.

Print the donuts ear-face down or cup-up as the bureau prefers, with the spikes supported. Print the modules with the outer face down. Print the tool flat. The printable spikes on Part 2 are prototype geometry; stainless-steel barbed spikes can later occupy the same pentagon.

A full set is five small parts: two donuts, two modules, and the tool. At current bureau pricing that set is typically around 10 United States Dollars (USD) before shipping. Australian Dollars (AUD) totals depend on the exchange rate and freight on the day of the order.

## Upload to JLCPCB / JLC3DP

1. Create or sign in to a JLCPCB account.
2. Open the 3D printing quote page at [https://jlc3dp.com/3d-printing-quote](https://jlc3dp.com/3d-printing-quote).
3. Upload one STL per part from `hardware/3d-housing/stl/`. Each file must contain a single solid.
4. Choose Stereolithography (SLA) resin for the first ~$10 fit check, or nylon for a tougher sample.
5. Leave units in millimetres. Confirm the donuts quote at about 30 mm across, not 30 inches.
6. Review the automatic wall-thickness check, especially around the 26 mm module and the 24.5 mm cell pocket.
7. Add the parts to the cart, submit the order, and wait for the engineering review email.
8. Pay from order history after the review is approved.

## Upload to PCBWay

1. Open the PCBWay 3D printing quote page at [https://www.pcbway.com/rapid-prototyping/3d-printing/](https://www.pcbway.com/rapid-prototyping/3d-printing/).
2. Upload the STL files one part at a time.
3. Select Stereolithography (SLA) resin or Selective Laser Sintering (SLS) nylon.
4. Set quantity to 1 for a first article.
5. Confirm millimetre units, then submit the request.
6. Wait for the review email, then pay and track the build.

## Fit sequence after the prints arrive

1. Place Part 2 on the back of the ear and Part 3 on the front so the five spikes enter the matching sockets.
2. Press the rings together until the barbs pass the socket throats and snap into the chambers. The donuts then stay on the ear.
3. Fit the Printed Circuit Board (PCB), rechargeable cell, and solar dome in Part 1, and fit its O-ring.
4. Fit the CR2450 or CR2477 cell in Part 4, and fit its O-ring.
5. Nest each module in its cup and lock the central bayonet with the two-pin tool.
6. To change a cell later, unlock the bayonet and lift the module. The donuts stay on the ear.

## Parametric rebuild examples

`render.sh` also writes the CR2477 front module, the matching taller Part 3 cup, and the cattle set. The cattle set uses the 13.0 mm ear span, longer spikes, and the CR2477 cell.

```bash
# CR2477 module and the matching taller front cup, sheep ear span
openscad -D 'USE_CR2477=true' -o stl/front_battery_module_cr2477.stl front_battery_module.scad
openscad -D 'USE_CR2477=true' -o stl/female_front_donut_cr2477.stl female_front_donut.scad

# Cattle span and CR2477
openscad -D 'ANIMAL_CLASS="cattle"' -D 'USE_CR2477=true' \
  -o stl/male_back_donut_cattle.stl male_back_donut.scad
```
