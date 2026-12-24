# Virtual Fencing Ear Tag Printed Circuit Board

**Author:** Warwick Cox  
**Package date:** 24 December 2026  
**Status:** Starter KiCad 8 package for freelance electrical engineer review

This folder holds the starter electronics package for the Virtual Fencing Ear Tag: a factory-oriented Bill of Materials (BOM), a KiCad 8 schematic, and a 24-millimetre circular 4-layer Printed Circuit Board (PCB). The tag uses Long Range Radio (LoRa) for farm check-ins and a Global Positioning System (GPS) receiver for virtual fence position. The mechanical housing, hybrid power architecture, and dual-ear operating model are described in the project disclosure. This package turns that architecture into a reviewable board set.

The files are a starter, not a fabrication release. Placement on the 24-millimetre outline is intentionally dense, remaining passives sit in a staging field beside the board, and radio matching values are placeholders. A freelance engineer should complete layout, retune the antennas, and sign off before boards are ordered.

## Files

| File | Purpose |
| --- | --- |
| `virtual-fencing-tag.kicad_pro` | KiCad 8 project |
| `virtual-fencing-tag.kicad_sch` | Starter schematic |
| `virtual-fencing-tag.kicad_pcb` | 24-millimetre circular 4-layer board with keep-outs and power zones |
| `BOM.csv` | JLCPCB Surface-Mount Technology (SMT) Bill of Materials (BOM) |
| `footprints.pretty/` | Project footprints for the 915 megahertz antenna, 1.575 gigahertz antenna, and contact pads |

Open the project in KiCad 8. The schematic uses global labels so each functional block can be reviewed without a fully routed drawing.

## Power and signal architecture

```mermaid
flowchart TD
    SolarPanel["Back-cap dome solar panel, about 25 millimetres"] --> Harvester["BQ25504 solar charger"]
    Harvester --> RechargeableCell["Rechargeable lithium coin cell, 3.6 to 4.2 volts"]
    PrimaryCell["Front-cap primary cell, CR2450 or CR2477 at 3.0 volts"] --> PowerMux["TPS2116 highest-voltage power multiplexer"]
    RechargeableCell --> PowerMux
    PowerMux --> BufferCap["220 microfarad buffer capacitor on VSYS"]
    BufferCap --> BuckBoost["TPS63031 buck-boost to 3.3 volts"]
    BuckBoost --> MCU["nRF52840 microcontroller and Bluetooth Low Energy radio"]
    MCU --> LoRa["SX1262 Long Range Radio at 915 megahertz"]
    MCU --> GPS["MAX-M10S Global Positioning System receiver"]
    MCU --> Accel["LIS3DH 3-axis accelerometer"]
    MCU --> Flash["W25Q128 16-megabyte flash"]
    MCU --> Cues["Piezo driver, vibration motor switch, optional stimulation pads"]
    RechargeableCell --> Sense["Battery voltage dividers to Analog-to-Digital Converter pins"]
    PrimaryCell --> Sense
    Sense --> MCU
```

Operating notes for the same power path:

1. The dome solar panel charges the rechargeable cell through the BQ25504 harvester.
2. The TPS2116 selects the higher of the rechargeable rail and the primary rail, and blocks reverse current into the primary cell.
3. The 220 microfarad capacitor supplies Long Range Radio (LoRa) and Global Positioning System (GPS) pulse current.
4. The TPS63031 makes a 3.3 volt rail so the radios, flash, and sensors stay inside their supply limits when the rechargeable cell is at 4.2 volts, and still run when the tag has fallen back to the 3.0 volt primary cell.
5. High-value dividers report rechargeable-cell and primary-cell voltage to the microcontroller Analog-to-Digital Converter (ADC).

## Stackup and component choices

The board is a 24-millimetre circle on a 0.8-millimetre 4-layer stack:

| Layer | Role |
| --- | --- |
| F.Cu | Components, antenna feeds, and local ground pour |
| In1.Cu | Continuous ground plane |
| In2.Cu | 3.3 volt power plane |
| B.Cu | Secondary components, cell and solar contact pads, and ground pour |

A centre hole is reserved for the through-ear stud. Keep-out zones sit under the Global Positioning System (GPS), Long Range Radio (LoRa), and Bluetooth Low Energy (BLE) antennas so the reviewing engineer starts from a cleared antenna land rather than a solid pour.

Why the major parts were chosen:

- **nRF52840-QIAA-R.** One die provides the microcontroller, Bluetooth Low Energy (BLE) pairing radio, Analog-to-Digital Converter (ADC), and optional Near Field Communication (NFC) pins. The Raytac MDBT50Q-1MV2 module would simplify antenna layout, but it is too large for this 24-millimetre outline once the Global Positioning System (GPS) receiver is fitted.
- **SX1262IMLTRT.** Discrete Long Range Radio (LoRa) for Australian 915 megahertz. Wio-SX1262 and E22-900M22S modules are workable on a larger board, but they do not fit this circle.
- **MAX-M10S-00B.** Ultra-low-power Global Positioning System (GPS) receiver with a compact Land Grid Array. Quectel L76K is the alternate.
- **LIS3DHTR.** Low-power 3-axis accelerometer used to motion-gate Global Positioning System (GPS) fixes and to log activity.
- **W25Q128JVPIQ.** 16-megabyte Serial Peripheral Interface (SPI) NOR flash for movement and grazing logs.
- **BQ25504RGTT.** Solar energy harvester for a small panel and a 3.6 to 4.2 volt rechargeable coin cell. MCP73831 or CN3065 remain alternates if the finished panel voltage is higher than the harvester input range.
- **TPS2116DRLR.** Ideal-diode power multiplexer that prefers the higher rail and blocks reverse current into the primary cell.
- **TPS63031DSKR.** Buck-boost regulator that holds 3.3 volts from either the 4.2 volt rechargeable rail or the 3.0 volt primary rail.
- **AO3400A switches.** One switch drives the 8 to 10 millimetre vibration motor. A second switch and series resistors provide the optional low-voltage stimulation pads.

Approximate electronics cost for the Surface-Mount Technology (SMT) parts is in the Bill of Materials (BOM). Cells, the solar panel, the motor, and the piezo are consigned mechanical parts.

## Electrical Engineer Pre-Manufacturing Review Checklist

Hand this package to a freelance engineer for a short layout and radio sign-off, typically about 200 to 400 Australian Dollars (AUD), before ordering from JLCPCB.

- Confirm the 24-millimetre outline, centre stud hole, and contact-pad positions against the cap mechanics.
- Re-place the staged passives onto the circular board and complete routing on the 4-layer stack.
- Recalculate BQ25504 over-voltage, under-voltage, and Maximum Power Point Tracking divider values for the finished solar panel and rechargeable cell.
- Confirm TPS2116 highest-voltage mode, reverse-current blocking, and seamless fallback from the rechargeable rail to the primary rail.
- Confirm TPS63031 stability from 3.0 volts to 4.2 volts input, including Long Range Radio (LoRa) transmit current.
- Check 915 megahertz Long Range Radio (LoRa) antenna impedance matching, feed length, and ground-plane clearance in the LoRa keep-out.
- Check 1.575 gigahertz Global Positioning System (GPS) antenna impedance matching, feed length, and ground-plane clearance in the GPS keep-out.
- Check 2.4 gigahertz Bluetooth Low Energy (BLE) matching and keep the BLE antenna clear of the stud and cell contacts.
- Verify crystal load capacitors, nRF52840 decoupling, and Serial Wire Debug pad access.
- Verify battery divider ratios against the Analog-to-Digital Converter (ADC) range and sleep leakage.
- Review piezo, vibration-motor, and optional stimulation drive levels and flyback protection.
- Run Electrical Rules Check and Design Rule Check after layout, then generate Gerbers and a JLCPCB assembly Bill of Materials (BOM) from the signed-off project.

Matching networks on this starter schematic are starting values only. The 915 megahertz and 1.575 gigahertz paths must be measured on the finished stackup.
