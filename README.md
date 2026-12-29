# Virtual Fencing Ear Tag System

**Author:** Warwick Cox  
**Publication date:** 24 December 2026  
**Document type:** Public defensive disclosure (prior-art publication)

The latest round virtual fencing ear tag has a charcoal cap inside a wider yellow stud rim. The image shows that tag worn in both ears by a cow, a sheep, and a goat.

![Round virtual fencing ear tag with a charcoal cap inside a wider yellow stud rim, worn in both ears by a cow, a sheep, and a goat](docs/images/ear-tag-cow-sheep-goat-concept.jpg)

This repository publishes the high-level mechanical, electrical, power-switching, and dual-ear coordination designs of Warwick Cox's Virtual Fencing Ear Tag system. The designs described here are intentionally published into the public domain as defensive prior art as of 24 December 2026.

The publication covers hardware architecture, mechanical serviceability, hybrid power, paired left-ear and right-ear operation, onboard sensing, and farm radio topology. It does not include proprietary firmware source code or detailed manufacturing Computer-Aided Design (CAD) tolerances.

## Concept visual

The image below shows the 28-millimetre compact dual-button solar ear tag concept: an exploded view of the round button-style housing, and the same tag worn on a sheep ear with the solar face exposed.

![Compact 28-millimetre dual-button solar ear tag concept, exploded view and fitted on a sheep ear](docs/images/dual-button-solar-ear-tag-concept.jpg)

## Project overview

The Virtual Fencing Ear Tag is a compact, reusable livestock ear tag that keeps an animal inside a software-defined paddock. Each tag combines:

- a round button-style mechanical housing that can be opened for battery service or electronics reuse without piercing the ear again;
- a hybrid power system that runs from a solar-recharged cell whenever that cell can supply the load, and falls back to a primary lithium cell when solar harvest is poor;
- paired left-ear and right-ear tags that share Global Positioning System (GPS) and virtual geofence duty so one tag can sleep while the other maintains containment;
- a small circular electronics assembly with motion sensing, local audio and vibration cues, onboard movement logging, and Long Range Radio (LoRa) check-ins to a farm base station.

Two identical tags are worn by the same animal, one in each ear. They pair over short-range radio, alternate active monitoring, and together provide continuous 24-hour virtual fence containment while sharing solar harvest and backup runtime.

## Core design pillars

1. **Compact dual-button reusable ear tag mechanical architecture.**  
   A round button-style livestock ear tag, 24 to 30 millimetres in diameter, uses a permanent through-ear centre stud and two removable screw-in caps. A push-to-unlock child-lock tooth mechanism sits inside a silicone O-ring. The O-ring is both the waterproof environmental seal and the axial return spring for the locking teeth. A shallow two-pin spanner recess unlocks the caps. Target mass is about 10 to 12 grams for lambs, 15 to 20 grams for sheep, goats, and calves, and 25 to 35 grams for adult cattle.

2. **Hybrid solar-plus-primary backup power architecture.**  
   The back cap houses a dome solar panel of about 25 millimetres and a rechargeable lithium coin cell at 3.6 to 4.2 volts. The front cap houses a non-rechargeable high-density primary lithium coin cell at 3.0 volts, such as the CR2450 cell type at 550 to 620 milliamp-hours or the CR2477 cell type at 1,000 milliamp-hours, or a cylindrical 3.6-volt Lithium Thionyl Chloride cell in thicker variants. An ideal-diode power multiplexer powers the tag from whichever source has the higher voltage, blocks reverse current into the non-rechargeable cell, and uses a buffer capacitor to smooth radio and Global Positioning System (GPS) pulse loads.

3. **Paired left and right dual-ear cooperative operation.**  
   Two identical tags on the same animal pair over Bluetooth Low Energy (BLE) or sub-gigahertz radio. They alternate active Global Positioning System (GPS) and virtual geofence monitoring with deep sleep, either on a fixed rotation such as 6 hours on and 6 hours off, or by handing active duty to the ear whose solar-recharged battery currently holds the higher state of charge. Solar harvest and backup runtime are effectively doubled while containment remains continuous.

4. **Compact electronics, geofence containment, and gateway architecture.**  
   A circular 4-layer double-sided Printed Circuit Board (PCB), 22 to 24 millimetres in diameter, stays intact inside one cap half. It carries a motion-gated Global Positioning System (GPS) receiver, a 3-axis accelerometer, onboard flash storage such as 16 megabytes, a quiet in-ear piezo audio buzzer, a miniature vibration motor, and optional low-voltage stimulation cues. Movement and grazing logs can be offloaded quickly over Bluetooth Low Energy (BLE) or Near Field Communication (NFC) during yarding or battery swaps. Farm connectivity uses Long Range Radio (LoRa) on sub-gigahertz bands, such as Australian 915 megahertz, with a farm base station and optional solar-powered ridge repeaters. Per-tag cellular Subscriber Identity Module (SIM) cards are not used. Tags initiate check-ins to download updated virtual paddock boundaries and report backup battery voltage.

## Full technical disclosure

The complete structured disclosure, including Mermaid diagrams of the hybrid power switch and dual-ear cooperative duty cycling, is published in:

**[Defensive Disclosure dated 24 December 2026](docs/DEFENSIVE_DISCLOSURE_2026-12-24.md)**

The starter KiCad Printed Circuit Board (PCB) project, schematic, 24-millimetre circular board outline, and Bill of Materials (BOM) are in [`hardware/pcb/`](hardware/pcb/README.md).

## Public-domain notice

The high-level mechanical, electrical, power-switching, and dual-ear coordination designs described in this repository are intentionally published into the public domain as defensive prior art as of 24 December 2026. Readers may use this publication as a dated public description of the Virtual Fencing Ear Tag system architecture disclosed herein.
