# Defensive Disclosure: Virtual Fencing Ear Tag System

**Author:** Warwick Cox  
**Publication date:** 24 December 2026  
**Publication type:** Public defensive disclosure (prior-art publication)  
**Repository artefact:** `docs/DEFENSIVE_DISCLOSURE_2026-12-24.md`

This document is a dated public technical disclosure of Warwick Cox's Virtual Fencing Ear Tag system. The high-level mechanical, electrical, power-switching, and dual-ear coordination designs described here are intentionally published into the public domain as defensive prior art as of 24 December 2026.

The disclosure is limited to hardware, mechanical, electrical, power, sensing, radio, and system architecture. It does not include proprietary firmware source code or detailed manufacturing Computer-Aided Design (CAD) tolerances.

## Concept visual

The figure shows the 28-millimetre compact dual-button solar ear tag concept. The left panel is an exploded view of the round button housing, the electronics core, the solar face, and the removable caps. The right panel shows the assembled tag worn on a sheep ear with the solar face exposed for harvest.

![Compact 28-millimetre dual-button solar ear tag concept, exploded view and fitted on a sheep ear](images/dual-button-solar-ear-tag-concept.jpg)

## System purpose

The Virtual Fencing Ear Tag is a compact livestock ear tag that holds an animal inside a software-defined paddock. A farm operator defines virtual paddock boundaries. Each tag estimates the animal's position, compares that position with the stored boundary, and issues local cues as the animal approaches or crosses the virtual fence. The tag also logs movement and grazing behaviour and reports status to a farm base station over Long Range Radio (LoRa).

The architecture is built around four cooperating designs:

1. a reusable dual-button mechanical ear tag that can be opened for service without piercing the ear again;
2. a hybrid solar-plus-primary power path that keeps the tag alive through shade, winter cloud, and mud fouling;
3. paired left-ear and right-ear tags that share Global Positioning System (GPS) duty while maintaining continuous containment;
4. a compact circular electronics assembly, local cueing, onboard logging, and a farm Long Range Radio (LoRa) gateway with optional ridge repeaters.

---

## 1. Compact Dual-Button Reusable Ear Tag Mechanical Architecture

### 1.1 Form factor and mass classes

The tag is a round button-style livestock ear tag. The outer diameter is 24 to 30 millimetres. The published concept visual uses a 28-millimetre body, which sits inside that range.

Mass is scaled to the animal class while keeping the same mechanical architecture:

| Animal class | Target assembled mass |
| --- | --- |
| Lambs | about 10 to 12 grams |
| Sheep, goats, and calves | 15 to 20 grams |
| Adult cattle | 25 to 35 grams |

Heavier classes may use a thicker cap stack, a larger primary cell, or a cylindrical Lithium Thionyl Chloride cell, as described in Section 2. The round button outline, centre stud, dual removable caps, child-lock teeth, silicone O-ring, and two-pin service recess remain the same.

The assembled tag presents a low, smooth outer profile. There are no protruding latches, clips, or levers that an animal can catch on fencing, wool, or vegetation and use to open the housing.

### 1.2 Permanent through-ear centre stud

A permanent centre stud passes through the ear. The stud is the structural spine of the tag. It is fitted once, in the same manner as a conventional livestock ear tag, and then remains in the ear for the service life of that piercing.

The stud provides:

- mechanical retention of the tag on the ear;
- a central axis for the front cap and the back cap;
- a protected path for electrical interconnects between the two cap halves, such as spring contacts or a short flex conductor passing through or beside the stud body;
- a fixed reference so that removing and refitting the caps does not change the position of the piercing.

Because the stud stays in the ear, later battery replacement or electronics replacement does not require a new piercing.

### 1.3 Two removable screw-in caps

The tag uses two removable screw-in caps:

- a **front cap**, which houses the non-rechargeable primary lithium cell;
- a **back cap**, which houses the dome solar panel and the rechargeable lithium coin cell.

Each cap screws onto the centre stud or onto a mating thread concentric with the stud. When both caps are fitted and locked, the electronics, cells, solar panel, and seals form a closed button assembly on the ear.

The screw engagement provides the main axial clamp. The child-lock tooth mechanism described below prevents that screw engagement from being undone by rubbing, chewing, or accidental impact.

One cap half retains the circular electronics assembly as an intact module. Opening the tag for service therefore does not require the Printed Circuit Board (PCB) to be dismantled, desoldered, or separated into loose parts.

### 1.4 Push-to-unlock child-lock tooth mechanism

Each removable cap is retained by a push-to-unlock child-lock tooth mechanism. Circumferential or radial teeth on the cap engage matching teeth on the stud-side hub. While the teeth are engaged, the cap cannot unscrew.

To unlock a cap, the operator must first push the cap axially inward, against spring force, far enough to disengage the teeth. Only then can the cap be rotated and unscrewed. Releasing the axial push allows the teeth to re-engage.

This two-action requirement is deliberate. Rubbing against a fence, trough, or another animal can apply rotation or a glancing push, but it does not reliably apply the combined axial push and rotation needed to clear the teeth and unscrew the cap. The caps therefore stay locked during ordinary animal movement.

### 1.5 Silicone O-ring as seal and return spring

The locking teeth sit inside a silicone O-ring. The same O-ring performs two mechanical jobs at once:

1. **Waterproof environmental seal.** The O-ring closes the cap joint against mud, water, dust, and lanolin. The sealed joint protects the cells, contacts, and electronics during rain, humidity, and yard washing.
2. **Axial return spring for the locking teeth.** When the operator pushes the cap inward to disengage the teeth, the O-ring compresses. When the push is released, the O-ring expands and returns the cap axially so the teeth re-engage.

Using one silicone O-ring for both sealing and tooth return keeps the button housing compact. A separate metal coil spring is not required for the child-lock return action. The O-ring remains a single serviceable elastomer at the cap joint.

### 1.6 Shallow two-pin spanner recess

The outer face of each serviceable cap includes a shallow two-pin spanner recess. A matching two-pin tool engages the recess, applies the axial push that compresses the O-ring and clears the locking teeth, and then rotates the cap.

The recess is shallow and sits flush or nearly flush with the cap face. Wool, mud, and rubbing contact cannot generate the two-point engagement of the spanner. An animal therefore cannot rub the caps off. A farm operator with the two-pin tool can still open the tag quickly in the yard.

The concept visual shows the two small engagement points on the gold cap face, which correspond to this two-pin recess.

### 1.7 Battery replacement and electronics reuse

With the two-pin tool, an operator can:

- unlock and unscrew the front cap to replace the primary lithium cell;
- unlock and unscrew the back cap to inspect or replace the rechargeable cell or solar cap assembly;
- remove the electronics-bearing cap half as an intact module and fit that module to another compatible centre stud.

In all of these service operations the through-ear centre stud remains in place. The ear is not pierced again. The same electronics can be reused across animals when a compatible stud is already present, or refitted to the same animal after a cell change.

After service, the operator screws each cap home until the teeth click into the locked position under O-ring return force. The tag is then sealed and ready to return to the animal.

---

## 2. Hybrid Solar-Plus-Primary Backup Power Architecture

### 2.1 Back-cap solar harvest and rechargeable cell

The back cap houses:

- a dome solar panel of about 25 millimetres diameter, facing outward so that it can harvest daylight while the tag is worn;
- a rechargeable lithium coin cell with an operating window of 3.6 to 4.2 volts.

The solar panel charges the rechargeable cell through a compact charge path on the tag electronics. When the rechargeable cell is charged, it is the preferred operating source for the tag.

The dome profile sheds water and mud more readily than a fully recessed flat window, while remaining inside the round button outline of the back cap.

### 2.2 Front-cap primary backup cell

The front cap houses a non-rechargeable high-density primary lithium cell. The baseline coin-cell options use the standard CR2450 and CR2477 lithium coin-cell type designations:

| Primary cell type | Nominal voltage | Typical capacity |
| --- | --- | --- |
| CR2450 lithium coin cell | 3.0 volts | 550 to 620 milliamp-hours |
| CR2477 lithium coin cell | 3.0 volts | 1,000 milliamp-hours |

Thicker tag variants, particularly for adult cattle, may instead use a cylindrical 3.6-volt Lithium Thionyl Chloride cell. Those cells provide high energy density and long shelf life in a larger cap volume.

The primary cell is a backup energy store. It is not charged by the solar panel. The power path must therefore prevent any reverse current from entering the primary cell.

### 2.3 Ideal-diode voltage-priority power multiplexer

The tag uses an ideal-diode power multiplexer to combine the rechargeable rail and the primary rail onto one system supply. An ideal diode in this disclosure means a controlled pass switch, typically a metal-oxide-semiconductor field-effect transistor (MOSFET) operated as a near-zero-drop diode, rather than a conventional silicon diode with a large forward voltage loss.

The multiplexer obeys a simple voltage-priority rule:

- the source with the higher terminal voltage supplies the tag;
- the other source is disconnected from the load rail;
- reverse current into either source, and in particular into the non-rechargeable primary cell, is blocked.

When the solar-recharged cell is charged, its voltage sits in the 3.6 to 4.2 volt window. That voltage is higher than a 3.0-volt CR2450 or CR2477 primary coin cell, so the tag runs entirely from the solar-recharged battery. The primary cell remains in reserve and is not discharged.

If a 3.6-volt Lithium Thionyl Chloride primary cell is fitted, the same higher-voltage rule still applies. A charged rechargeable cell near the top of its 3.6 to 4.2 volt window continues to win the multiplexer. As the rechargeable cell voltage falls, the primary cell takes over when it becomes the higher source.

### 2.4 Seamless fallback without reboot

Solar harvest can fall for long periods because of shade, winter cloud cover, a soiled solar face, or the animal lying with the panel against the body. As the rechargeable cell discharges, its terminal voltage falls.

When the rechargeable cell is no longer the higher source, the ideal-diode multiplexer transfers the load to the primary cell. The transfer is a power-path change on the supply rail. The tag does not reboot, does not drop virtual fence containment, and does not need a user action to select the backup cell.

When sunlight returns and the rechargeable cell is restored above the primary-cell voltage, the multiplexer returns the load to the solar-recharged battery. The primary cell is again held in reserve.

This automatic source selection is the core of the hybrid power architecture: solar energy is used whenever it is available, and the primary cell covers the intervals when it is not.

### 2.5 Reverse-current blocking

The primary cell is non-rechargeable. The ideal diode on the primary rail is oriented so that current can flow from the primary cell to the system load, and cannot flow from the solar charger or the rechargeable cell back into the primary cell.

The ideal diode on the rechargeable rail likewise prevents the primary cell from forcing current backward into the rechargeable cell or the solar charge path. Each source can feed the load. Neither source can charge or back-drive the other through the multiplexer.

### 2.6 Buffer capacitor for pulse loads

Long Range Radio (LoRa) transmissions and Global Positioning System (GPS) acquisition draw short, high current pulses. Coin cells and small solar-charged cells have limited pulse capability, especially in cold weather.

A buffer capacitor sits on the multiplexed system rail, after the ideal-diode power multiplexer and before the radio and Global Positioning System (GPS) loads. The capacitor supplies the pulse energy locally and is replenished from the active cell between pulses. This smoothing reduces voltage sag on the microcontroller and radio rails during transmit and satellite-acquisition events.

### 2.7 Hybrid power switch diagram

```mermaid
flowchart TD
    SolarPanel["Back-cap dome solar panel, about 25 millimetres"] --> ChargePath["Solar charge path"]
    ChargePath --> RechargeableCell["Rechargeable lithium coin cell, 3.6 to 4.2 volts"]
    PrimaryCell["Front-cap primary lithium cell, 3.0 volts CR2450 or CR2477, or 3.6 volts Lithium Thionyl Chloride"] --> PrimaryIdealDiode["Ideal diode on primary rail"]
    RechargeableCell --> RechargeableIdealDiode["Ideal diode on rechargeable rail"]
    RechargeableIdealDiode --> Multiplexer["Voltage-priority power multiplexer: higher source voltage supplies the tag"]
    PrimaryIdealDiode --> Multiplexer
    Multiplexer --> BufferCapacitor["Buffer capacitor for radio and Global Positioning System pulse loads"]
    BufferCapacitor --> TagLoads["Tag electronics, Global Positioning System receiver, and Long Range Radio"]
    PrimaryIdealDiode -.->|"blocks reverse current into the non-rechargeable cell"| PrimaryCell
    RechargeableIdealDiode -.->|"blocks reverse current into the rechargeable rail"| RechargeableCell
```

Operating summary of the same power switch:

1. Daylight charges the rechargeable cell through the back-cap solar panel.
2. While the rechargeable cell remains the higher-voltage source, the tag runs entirely from solar-recharged energy.
3. During prolonged shade, winter cloud, or mud fouling, the rechargeable cell voltage falls and the multiplexer selects the primary cell without rebooting the tag.
4. Reverse current into the non-rechargeable primary cell is blocked at all times.
5. The buffer capacitor absorbs Long Range Radio (LoRa) and Global Positioning System (GPS) pulse loads on the common rail.

---

## 3. Paired Left/Right Dual-Ear Cooperative Operation

### 3.1 Two identical tags on one animal

Each animal wears two identical ear tags: one in the left ear and one in the right ear. The tags are the same mechanical, electrical, and radio design. Either tag can act as the active monitor or as the sleeping partner.

The two tags are wirelessly paired over short-range radio. The pairing radio is Bluetooth Low Energy (BLE) or a sub-gigahertz short-range link. Pairing is local to the animal. The tags exchange duty state, battery state of charge, and a heartbeat that confirms the partner tag is still present.

Because the tags sit on opposite ears, they also see different sky view and different solar exposure as the animal turns, grazes, and lies down. Cooperative operation uses that diversity.

### 3.2 Alternating active duty and deep sleep

Only one tag of the pair needs to run active Global Positioning System (GPS) and virtual geofence monitoring at a given time. The partner tag enters deep sleep.

While a tag is in deep sleep:

- Global Positioning System (GPS) acquisition is stopped;
- virtual geofence computation is stopped on that tag;
- the solar panel on that ear can continue to charge its rechargeable cell;
- the short-range pairing radio wakes on a low-duty schedule to exchange heartbeat and battery state of charge.

While a tag is active:

- it acquires position with the motion-gated Global Positioning System (GPS) receiver;
- it compares position with the stored virtual paddock boundary;
- it issues local cues if the animal approaches or crosses the boundary;
- it remains responsible for containment until duty is handed to the partner.

The animal therefore remains under continuous 24-hour virtual fence containment. Containment responsibility moves from ear to ear. It is not dropped during the handoff.

### 3.3 Fixed rotation

In the fixed-rotation mode, the paired tags alternate on a timed schedule. A representative schedule is 6 hours on and 6 hours off:

- hours 0 to 6: left-ear tag active, right-ear tag in deep sleep;
- hours 6 to 12: right-ear tag active, left-ear tag in deep sleep;
- the pattern then repeats.

Any similar fixed rotation is within the same design, provided that one tag remains active for containment while the other sleeps and harvests solar energy.

### 3.4 Dynamic handoff by solar-recharged state of charge

In the dynamic mode, the paired tags hand active duty to whichever ear currently holds the higher solar-recharged battery state of charge.

The tags periodically compare rechargeable-cell state of charge over the short-range pairing link. If the sleeping tag's rechargeable cell is materially higher than the active tag's rechargeable cell, the pair schedules a handoff:

1. the currently sleeping tag wakes and starts Global Positioning System (GPS) and geofence monitoring;
2. the pair confirms that the newly active tag has a valid position and boundary set;
3. the previously active tag enters deep sleep.

This policy sends active duty to the ear that has recently harvested more solar energy, for example the ear that faced the sun while the animal grazed. The opposite ear then sleeps and continues to charge. Over a day, both solar faces contribute, and neither rechargeable cell is driven down by continuous Global Positioning System (GPS) duty.

Fixed rotation and dynamic state-of-charge handoff are alternative schedulers for the same paired architecture. A practical implementation may use dynamic handoff when both tags report reliable state of charge, and fall back to fixed rotation if pairing telemetry is temporarily unavailable.

### 3.5 Effect on harvest, backup runtime, and containment

Paired cooperative operation provides three system-level results:

- **Doubled effective solar harvest.** Each ear has its own solar panel and rechargeable cell. While one tag sleeps, that ear continues to collect energy.
- **Doubled effective backup runtime.** Active Global Positioning System (GPS) and geofence load is shared across two primary cells and two rechargeable cells, rather than being drawn from a single tag for the whole day.
- **Continuous 24-hour containment.** At every moment, one tag of the pair remains responsible for position monitoring and virtual fence cues.

If short-range pairing is lost, each tag can continue as an independent monitor using its own hybrid power path. Pairing is an energy-sharing and duty-sharing optimisation. It is not required for a single tag to enforce a stored virtual boundary.

### 3.6 Dual-ear cooperative duty-cycling diagram

```mermaid
flowchart TD
    PairStart["Left-ear tag and right-ear tag paired on the same animal"] --> ShortRangeLink["Short-range pairing over Bluetooth Low Energy or sub-gigahertz radio"]
    ShortRangeLink --> Scheduler{"Duty scheduler"}
    Scheduler -->|"fixed rotation, for example 6 hours on and 6 hours off"| FixedHandoff["Timed handoff of active duty to the partner tag"]
    Scheduler -->|"dynamic mode"| CompareCharge["Compare solar-recharged battery state of charge"]
    CompareCharge --> DynamicHandoff["Hand active duty to the ear with the higher state of charge"]
    FixedHandoff --> ActiveTag["Active tag: Global Positioning System and virtual geofence monitoring"]
    DynamicHandoff --> ActiveTag
    FixedHandoff --> SleepTag["Partner tag: deep sleep while solar charging continues"]
    DynamicHandoff --> SleepTag
    ActiveTag --> Containment["Continuous 24-hour virtual fence containment"]
    SleepTag --> Harvest["Solar harvest and backup runtime shared across both ears"]
    Containment --> Heartbeat["Heartbeat and battery state of charge exchanged on the pairing link"]
    Harvest --> Heartbeat
    Heartbeat --> Scheduler
```

Handoff sequence used by the same cooperative pair:

```mermaid
sequenceDiagram
    participant LeftTag as Left-ear tag
    participant RightTag as Right-ear tag
    participant PairRadio as Short-range pairing radio
    LeftTag->>PairRadio: Active duty with Global Positioning System and geofence monitoring
    RightTag->>PairRadio: Deep sleep with solar charging continuing
    PairRadio-->>LeftTag: Partner heartbeat and state of charge
    PairRadio-->>RightTag: Partner heartbeat and state of charge
    LeftTag->>RightTag: Handoff after 6 hours, or when the right-ear state of charge is higher
    RightTag->>PairRadio: Wake and start Global Positioning System and geofence monitoring
    LeftTag->>PairRadio: Confirm containment transfer, then enter deep sleep
    RightTag->>PairRadio: Active duty continues without a containment gap
```

---

## 4. Compact Electronics, Geofence Containment, and Gateway Architecture

### 4.1 Circular 4-layer Printed Circuit Board

The electronics are built on a circular 4-layer double-sided Printed Circuit Board (PCB), 22 to 24 millimetres in diameter. The board diameter sits inside the 24 to 30 millimetre tag body and leaves room for the housing wall, O-ring land, and cap thread.

The Printed Circuit Board (PCB) is kept intact inside one cap half. It is a single reusable electronics module. Four copper layers allow the radio, Global Positioning System (GPS) receiver, power multiplexer, sensors, and storage to coexist on a small circular outline without stacking a second loose board.

The module includes the ideal-diode power multiplexer, buffer capacitor, charge path for the rechargeable cell, and the digital electronics described below.

### 4.2 Motion-gated Global Positioning System and 3-axis accelerometer

A Global Positioning System (GPS) receiver provides position for virtual geofence checks. Continuous Global Positioning System (GPS) tracking is expensive in energy on a coin-cell tag, so the receiver is motion-gated.

A 3-axis accelerometer measures movement of the ear and, by extension, activity of the animal. The tag uses that motion signal to decide when a fresh Global Positioning System (GPS) fix is useful:

- during rest, fix rate is reduced and the receiver can remain off for longer intervals;
- during walking, grazing movement, or approach toward a stored boundary, fix rate is increased;
- a sudden movement after rest can wake the receiver for a confirming fix.

Motion gating keeps containment responsive when the animal is moving, and saves energy when the animal is stationary. The accelerometer data are also part of the movement and grazing log.

### 4.3 Onboard flash storage and contactless offload

The tag carries onboard flash storage, for example 16 megabytes, for continuous movement and grazing data logging. Logged records can include time, position samples, accelerometer activity, cue events, battery voltages, and duty-cycle handoffs.

The stored log is offloaded by fast contactless transfer during yarding or battery swaps. The offload radios are:

- Bluetooth Low Energy (BLE), for a handheld reader or yard gateway in close proximity;
- Near Field Communication (NFC), for a very short-range tap during handling or cap service.

Contactless offload avoids opening the tag solely to retrieve data, and avoids a high-power long-range transfer of bulk logs over the farm Long Range Radio (LoRa) link. Long Range Radio (LoRa) remains available for compact status and boundary traffic.

### 4.4 Local cueing: piezo audio, vibration, and optional stimulation

The tag can issue local cues in the ear when the animal approaches or crosses a virtual boundary. The cue set is:

- a quiet in-ear piezo audio buzzer, which delivers an audible tone close to the ear;
- a miniature vibration motor, which delivers a haptic cue through the tag body;
- optional low-voltage stimulation cues, including Electrical Muscle Stimulation (EMS) as an optional cue class in variants that fit the extra drive circuitry.

Cueing is local to the tag. It does not depend on a continuous farm-radio session at the moment the animal meets the boundary. The stored virtual paddock polygon or equivalent boundary description remains on the tag, so containment continues if the animal is temporarily out of range of the base station.

### 4.5 Long Range Radio farm gateway, without per-tag cellular Subscriber Identity Module cards

Farm connectivity uses Long Range Radio (LoRa) on sub-gigahertz bands, such as Australian 915 megahertz. A farm base station receives tag check-ins and sends boundary updates.

Optional solar-powered ridge repeaters extend coverage across hilly terrain. A repeater receives a tag or base-station packet and retransmits it over the next hop, so a gully or ridge does not require every tag to reach the homestead directly.

This farm radio architecture eliminates per-tag cellular Subscriber Identity Module (SIM) cards. Tags do not carry a cellular modem, a cellular antenna budget, or a per-animal cellular subscription. Coverage is provided by the farm's own Long Range Radio (LoRa) base station and, where needed, ridge repeaters.

### 4.6 Tag-initiated check-ins

Tags initiate check-ins to the farm base station. A tag wakes its Long Range Radio (LoRa) transmitter on a schedule, or after a notable event such as a boundary update request, a low backup-battery threshold, or a pairing fault, and sends a compact uplink.

During the check-in the tag can:

- download updated virtual paddock boundaries;
- report backup battery voltage, and rechargeable-cell voltage where useful;
- report identity, duty state, and a short health summary.

Tag-initiated check-ins keep the receiver off for most of the time. The tag does not listen continuously for the base station. After the uplink, the tag opens a short receive window for the downlink, stores any new boundary, and returns to its duty or sleep state.

Updated boundaries received by one tag of a pair can be shared with the partner over the short-range Bluetooth Low Energy (BLE) or sub-gigahertz pairing link, so both ears hold the same virtual paddock definition.

### 4.7 Farm radio topology diagram

```mermaid
flowchart TD
    LeftEarTag["Left-ear tag"] --> PairLink["Paired over Bluetooth Low Energy or sub-gigahertz radio"]
    RightEarTag["Right-ear tag"] --> PairLink
    PairLink --> CheckIn["Tag-initiated Long Range Radio check-in on a sub-gigahertz band"]
    CheckIn --> DirectPath["Direct path to the farm base station"]
    CheckIn --> RidgePath["Optional path through a solar-powered ridge repeater"]
    DirectPath --> FarmBase["Farm Long Range Radio base station"]
    RidgePath --> FarmBase
    FarmBase --> Downlink["Downlink: updated virtual paddock boundaries"]
    CheckIn --> VoltageReport["Uplink: backup battery voltage report"]
    YardReader["Yard reader using Bluetooth Low Energy or Near Field Communication"] --> LogOffload["Contactless movement and grazing log offload during yarding or battery swaps"]
```

---

## 5. Combined operating sequence

The four designs operate together as follows.

1. A permanent centre stud is fitted through the ear. The electronics module, primary cell, rechargeable cell, and solar back cap are assembled into the dual-button housing and locked by the child-lock teeth and silicone O-ring.
2. A second identical tag is fitted to the other ear. The two tags pair over Bluetooth Low Energy (BLE) or sub-gigahertz radio.
3. Each tag charges its rechargeable cell from its own dome solar panel. The ideal-diode multiplexer runs each tag from the higher-voltage source and holds the primary cell in reserve.
4. One tag of the pair performs motion-gated Global Positioning System (GPS) fixes and virtual geofence checks. The partner sleeps, continues solar harvest, and maintains a pairing heartbeat.
5. Duty rotates on a fixed schedule, or moves to the ear with the higher solar-recharged state of charge. Containment remains continuous across the handoff.
6. If solar harvest is poor, the affected tag falls back to its primary cell without reboot. The buffer capacitor supports radio and Global Positioning System (GPS) pulses.
7. On a tag-initiated Long Range Radio (LoRa) check-in, the tag reports backup battery voltage and downloads any updated virtual paddock boundary. Ridge repeaters may forward the check-in on hilly farms.
8. During yarding or a battery swap, movement and grazing logs are offloaded over Bluetooth Low Energy (BLE) or Near Field Communication (NFC). Caps are opened with the two-pin spanner. The centre stud stays in the ear, and the electronics module can be reused.

---

## 6. Publication scope

This disclosure publishes the following as of 24 December 2026:

- the compact dual-button reusable ear tag mechanical architecture, including the permanent through-ear centre stud, removable screw-in caps, push-to-unlock child-lock teeth, dual-role silicone O-ring, and shallow two-pin spanner recess;
- the hybrid solar-plus-primary backup power architecture, including the back-cap solar panel and rechargeable cell, front-cap primary cell, ideal-diode voltage-priority multiplexer, reverse-current blocking, seamless fallback, and pulse buffer capacitor;
- paired left-ear and right-ear cooperative operation, including short-range pairing, fixed or state-of-charge-based duty cycling, shared solar harvest, and continuous containment;
- the compact circular Printed Circuit Board (PCB) electronics, motion-gated Global Positioning System (GPS) sensing, onboard logging, contactless offload, local cueing, and Long Range Radio (LoRa) farm gateway architecture without per-tag cellular Subscriber Identity Module (SIM) cards.

Proprietary firmware source code and detailed manufacturing Computer-Aided Design (CAD) tolerances are outside the scope of this publication.

**End of defensive disclosure. Publication date: 24 December 2026. Author: Warwick Cox.**
