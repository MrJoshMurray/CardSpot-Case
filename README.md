# CardSpot Case

A 3D-printable case for the [CardSpot](https://github.com/MrJoshMurray/CardSpot) hotspot. It holds an
MMDVM_HS hat on an ESP32-S3 USB bridge carrier board, and clips onto the back of an M5Stack Cardputer Zero
with two LEGO Technic pins.

![The case fitted to the back of a Cardputer Zero](images/on-cardputer.png)

![Exploded view: base, boards, lid and spacers](images/exploded.png)

## What it fits

- **Hat:** [BI7JTA duplex MMDVM_HS hat](https://www.bi7jta.org/shop/duplex-mini-hotspot-board-with-ceramic-antenna-84#attr=174,121),
  Ver 2.0, with the 0.96" OLED (Pi Zero footprint, 65 x 30 mm)
- **Carrier:** [mmdvm_hs_hat_bluetooth](https://github.com/marrold/mmdvm_hs_hat_bluetooth), 65 x 30 mm, with an
  ESP32-S3 SuperMini running the [ESP32-S3-BRIDGE](https://github.com/MrJoshMurray/ESP32-S3-BRIDGE) firmware. Its
  USB-C sits on a long edge, near the middle, and it joins the hat with 2x5 headers
- **Host:** M5Stack Cardputer Zero (optional: without the mount it's a standalone case)

The heights were measured with calipers on the build it was designed for:

| Measurement | Value |
| --- | --- |
| Gap between the top of the carrier and the underside of the hat | 11.3 mm |
| Top of the OLED glass above the hat | 5.9 mm |
| Solder pins under the carrier | 2.0 mm |
| Tallest part on top of the carrier (the USB-C) | 6.3 mm |

If your stack is different, change the values at the top of `cardspot-case.scad` and export the STLs again.

## Features

- A window for the OLED, bevelled on the outside, and a slot showing the mode LEDs with their labels
- The USB-C notch is open at the bottom, so the lid drops straight over the cable
- Vents in the back wall, level with the gap between the boards
- Two LEGO Technic pin bosses that line up with the middle pair of Technic holes on the back of the
  Cardputer Zero (4 mm below its top edge, 40 mm apart)
- Size: 70.2 x 42.7 x 28.1 mm

## Printing

The case was printed on a Bambu Lab A1 mini in Bambu PETG Basic on the textured PEI plate. It used 0.12 mm layers
and no supports, took about 1 h 50 min and used 25 g of filament. 0.2 mm layers work too.

- `stl/cardspot-case-plate.stl`: every part on one plate
- `stl/cardspot-base.stl`, `stl/cardspot-lid.stl` and `stl/cardspot-spacers.stl`: the same parts separately.
  The lid is already upside down, so its flat top sits on the bed.

Don't use metal-filled or carbon-filled filament, because it would detune the hat's chip antennas.

## Parts you need

- 4 x M2.5 x 22 mm pan or button head screws. M2.5 is needed because the board holes are 2.75 mm, and M3 won't go
  through.
- 2 x LEGO Technic friction pins (2780, the black ones), for the Cardputer mount
- The four printed spacers

## Assembly

1. Push a Technic pin into each boss from inside the base, until the collar sits flush.
2. Put the carrier on the base posts with its USB-C towards the notch in the base lip. Then put a spacer over each
   hole and the hat on top.
3. Lower the lid over the stack and drive the four screws up from underneath. They go through the base, both
   boards and the spacers, then tap into the lid pillars. Don't over-tighten them.
4. Press the case onto the back of the Cardputer, with the pins in the middle two Technic holes and the
   USB-C end at the Cardputer's top edge. A short right-angle USB-C cable reaches the port on the side.

With the Cardputer upright, the OLED reads upside down. It's the right way up when you flip the Cardputer over
top-to-bottom.

## Editing

`cardspot-case.scad` is parametric [OpenSCAD](https://openscad.org/). Set `PART` to `base`, `lid`, `spacers`,
`plate`, `all` (exploded preview) or `assembled`. Set `MOUNT = false` for a standalone base with vents instead of
the Cardputer mount. When you render, the console shows the case size, spacer length and screw length.

The `onback` preview shows the case on a Cardputer Zero. For that, convert M5Stack's CardputerZero STEP model to
`cz.stl` next to the .scad file. The model isn't included here.

## Licence

[CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/): free to share and adapt for non-commercial use, with credit, under the same licence. See [LICENSE](LICENSE).
