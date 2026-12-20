// CardSpot hotspot case - v3 (19-Dec-2026), tuned for Bambu A1 mini + Bambu PETG
// v2: base clips onto the back of the Cardputer Zero with two standard
// LEGO Technic friction pins (2780), using the Technic holes along the
// Cardputer's top edge (positions taken from M5Stack's CardputerZero.step).
// v3: heights measured with calipers; the pin bosses now sit in a strip in
// front of the boards instead of under them, so the stack sits lower.
// For: BI7JTA duplex MMDVM_HS hat v2.0 (Pi Zero size) stacked on the
// blue ESP32-S3 bridge carrier board, joined by 2x5 headers.
//
// Parts (set PART below, or use the per-part STLs):
//   "base"    - floor plate with four posts the carrier board sits on
//   "lid"     - top shell with OLED window, LED window and USB-C notch
//   "spacers" - four tubes that go between the two boards
//   "plate"   - base, lid and spacers together, ready to print in one go
//   "all"     - exploded preview (not for printing)
//   "onback"  - preview fitted to the Cardputer Zero (needs cz.stl, see below)
//
// Fixing: 4 x M2.5 screws from underneath, through base post, carrier,
// spacer, hat, and into the lid pillar (self-tapping into plastic).
// Screw length is echoed in the console when you render.
//
// Coordinates: X along the 65 mm length, Y across the 30 mm width,
// Y = 0 is the edge with the USB-C socket, looking down on the OLED.

PART = "all";

/* [Measure these and adjust] */
pcb_l        = 65.0;   // both boards, Pi Zero footprint
pcb_w        = 30.0;
pcb_t        = 1.6;
board_gap    = 11.3;   // gap between top of blue board and underside of green hat
oled_h       = 5.9;    // top of OLED glass above top surface of green hat
under_pins   = 2.0;    // how far solder pins stick out under the blue board

hole_inset   = 3.5;    // Pi Zero hole centres, 58 x 23 mm pattern
hole_d       = 2.75;   // M2.5 clearance

/* [USB-C on the bridge, front edge] */
usb_x        = 32.5;   // centre along the front edge
usb_w        = 13.0;   // opening width (fits most cable overmoulds)
usb_h        = 9.0;    // opening height above the blue board's top surface

/* [Windows in the lid, in hat coordinates] */
oled_win     = [11, 11, 26, 14.5];  // x, y, width, height
led_win      = [58.5, 9.5, 5.5, 12.5];

/* [Cardputer Zero mount] */
MOUNT        = true;   // false = plain base with vents, for standalone use
// Cardputer back: Technic holes 4 mm below the top edge at x = 6, 22, 62, 78
// (84 mm wide). The case is centred, so the two middle holes land inside it.
pin_x        = [22 - 6.9, 62 - 6.9]; // pin centres in case coordinates
pin_y        = 6.0;    // pin centre from the case's USB-C edge (wall + 0.3 + boss radius)
pin_hole_d   = 4.9;    // LEGO is 4.8; PETG holes print slightly small
pin_cb_d     = 6.4;    // counterbore for the pin collar / tip lip
pin_cb_depth = 0.8;
pin_len      = 7.8;    // grip length for one half of a Technic pin
boss_d       = 7.4;
cz_stl       = "cz.stl"; // Cardputer Zero model as STL (convert M5Stack's STEP), only for the "onback" preview

/* [Case] */
wall         = 2.0;
floor_t      = 2.4;
top_t        = 1.8;
clear        = 0.6;    // gap round the PCBs
corner_r     = 3.0;
lip_h        = 2.0;    // alignment lip on the base
post_d       = 7.2;    // wide enough to sink the screw head deep into it
pillar_d     = 5.5;
pilot_d      = 2.2;    // self-tap pilot for M2.5 in the lid pillar
head_d       = 5.4;    // M2.5 pan/cap head counterbore
head_depth   = 2.8;    // button/pan head sits below the surface that touches the Cardputer
spacer_od    = 5.0;    // keep small: the 2x5 headers sit close to the holes
callsign     = "";      // engraved on the lid, "" for none
text_size    = 4.2;

$fn = 48;

// ---- derived ----
in_l   = pcb_l + 2*clear;
front_extra = MOUNT ? (pin_y + boss_d/2 + 0.4) - (wall + clear) : 0; // strip for the pin bosses
in_w   = pcb_w + 2*clear + front_extra;
out_l  = in_l + 2*wall;
out_w  = in_w + 2*wall;
post_h = under_pins + 1.0;                // floor top to carrier underside
carrier_z = floor_t + post_h;             // underside of blue board
hat_z     = carrier_z + pcb_t + board_gap;// underside of green hat
hat_top   = hat_z + pcb_t;
inner_top = hat_top + oled_h + 0.5;
lid_h     = inner_top + top_t - floor_t;  // lid sits on the floor plate
pcb_off   = [wall + clear, wall + clear + front_extra]; // PCB origin in case coords

holes = [[hole_inset, hole_inset], [pcb_l-hole_inset, hole_inset],
         [hole_inset, pcb_w-hole_inset], [pcb_l-hole_inset, pcb_w-hole_inset]];

pillar_len = inner_top - hat_top;
pillar_engage = min(6, pillar_len - 1.2);
screw_len = (floor_t - head_depth) + post_h + pcb_t + board_gap + pcb_t + pillar_engage;
echo(str("Overall case: ", out_l, " x ", out_w, " x ", floor_t + lid_h, " mm"));
screw_max = (floor_t - head_depth) + post_h + pcb_t + board_gap + pcb_t + pillar_len - 1.2;
stock = [30, 25, 22, 20, 16, 12];
screw_pick = [for (l = stock) if (l <= screw_max) l][0];
echo(str("Screw: M2.5 x ", screw_pick, " button or pan head (", screw_pick - (screw_max + 1.2 - pillar_len), " mm into the lid pillar)"));
echo(str("Spacer length: ", board_gap, " mm"));
echo(str("Lid pillar length: ", inner_top - hat_top, " mm (screw must not be longer than about ", (floor_t - head_depth) + post_h + pcb_t + board_gap + pcb_t + inner_top - hat_top - 1.2, " mm)"));

module rrect(l, w, h, r) {
    translate([r, r, 0]) linear_extrude(h)
        offset(r) square([l-2*r, w-2*r]);
}

module at_holes() { for (h = holes) translate([pcb_off[0]+h[0], pcb_off[1]+h[1], 0]) children(); }

module base() {
    difference() {
        union() {
            rrect(out_l, out_w, floor_t, corner_r);
            // alignment lip just inside the lid wall
            difference() {
                translate([wall+0.25, wall+0.25, 0]) rrect(in_l-0.5, in_w-0.5, floor_t+lip_h, max(corner_r-wall,0.5));
                translate([wall+1.45, wall+1.45, 0]) rrect(in_l-2.9, in_w-2.9, floor_t+lip_h+1, 0.5);
            }
            at_holes() cylinder(d=post_d, h=carrier_z);
            if (MOUNT) for (x = pin_x) translate([x, pin_y, 0]) cylinder(d=boss_d, h=pin_len);
        }
        if (MOUNT) for (x = pin_x) translate([x, pin_y, 0]) {
            translate([0,0,-1]) cylinder(d=pin_hole_d, h=pin_len+2);
            translate([0,0,-0.01]) cylinder(d=pin_cb_d, h=pin_cb_depth);              // collar side
            translate([0,0,pin_len-pin_cb_depth]) cylinder(d=pin_cb_d, h=pin_cb_depth+1); // tip lip
        }
        at_holes() {
            translate([0,0,-1]) cylinder(d=hole_d, h=carrier_z+2);
            translate([0,0,-0.01]) cylinder(d=head_d, h=head_depth);
        }
        // USB-C gap in the lip
        translate([pcb_off[0]+usb_x-usb_w/2, -1, floor_t]) cube([usb_w, wall+3, lip_h+1]);
        // vent slots under the bridge board (standalone only)
        if (!MOUNT) for (i = [-2:2]) translate([pcb_off[0]+pcb_l/2 + i*5 - 0.9, pcb_off[1]+8, -1]) cube([1.8, 14, floor_t+2]);
    }
}

module lid() {
    difference() {
        union() {
            difference() {
                translate([0,0,floor_t]) rrect(out_l, out_w, lid_h, corner_r);
                translate([wall, wall, floor_t-1]) rrect(in_l, in_w, inner_top-floor_t+1, max(corner_r-wall,0.5));
            }
            // pillars down to the hat
            at_holes() translate([0,0,hat_top]) cylinder(d=pillar_d, h=inner_top-hat_top+0.1);
        }
        // screw pilots
        at_holes() translate([0,0,hat_top-1]) cylinder(d=pilot_d, h=pillar_engage+1);
        // OLED window, bevelled on the outside
        translate([pcb_off[0]+oled_win[0], pcb_off[1]+oled_win[1], inner_top-0.1]) {
            cube([oled_win[2], oled_win[3], top_t+1]);
            translate([0,0,top_t*0.5+0.1]) hull() {
                cube([oled_win[2], oled_win[3], 0.01]);
                translate([-1.2,-1.2,top_t*0.5]) cube([oled_win[2]+2.4, oled_win[3]+2.4, 0.01]);
            }
        }
        // LED window
        translate([pcb_off[0]+led_win[0], pcb_off[1]+led_win[1], inner_top-0.1])
            cube([led_win[2], led_win[3], top_t+1]);
        // USB-C notch, open at the bottom so the lid drops over the plug
        translate([pcb_off[0]+usb_x-usb_w/2, -1, floor_t-1])
            cube([usb_w, wall+2, (carrier_z+pcb_t+usb_h) - floor_t + 1]);
        // side vents on the back wall, level with the gap between boards
        for (i = [-3:3]) translate([pcb_off[0]+pcb_l/2 + i*6 - 0.9, out_w-wall-1, carrier_z+pcb_t+2])
            cube([1.8, wall+2, max(board_gap-4, 3)]);
        // callsign
        if (callsign != "")
            translate([pcb_off[0]+oled_win[0]+oled_win[2]/2, pcb_off[1]+5.5, floor_t+lid_h-0.6])
                linear_extrude(1) text(callsign, size=text_size, halign="center", valign="center",
                                        font="Liberation Sans:style=Bold");
    }
}

module spacer() {
    difference() {
        cylinder(d=spacer_od, h=board_gap - 0.2);
        translate([0,0,-1]) cylinder(d=hole_d, h=board_gap+2);
    }
}

module spacers() { for (i=[0:3]) translate([i*8, 0, 0]) spacer(); }

// Rough board models for the preview only
module boards() {
    color("RoyalBlue") translate([pcb_off[0], pcb_off[1], carrier_z]) cube([pcb_l, pcb_w, pcb_t]);
    color("Black") translate([pcb_off[0]+usb_x-4.5, pcb_off[1]-1, carrier_z+pcb_t+1]) cube([9, 7, 3.2]);
    color("DimGray") for (x=[8.3, pcb_l-18.8]) translate([pcb_off[0]+x, pcb_off[1]+pcb_w-7, carrier_z+pcb_t]) cube([10.5, 5.2, board_gap]);
    color("ForestGreen") translate([pcb_off[0], pcb_off[1], hat_z]) cube([pcb_l, pcb_w, pcb_t]);
    color("MidnightBlue") translate([pcb_off[0]+9.5, pcb_off[1]+3, hat_top]) cube([28, 27, oled_h]);
}

if (PART == "plate") {   // everything laid out for one print on a 180 x 180 mm bed
    base();
    translate([0, out_w + 6, 0]) translate([0, out_w, floor_t+lid_h]) rotate([180,0,0]) lid();
    translate([out_l + 8, 4, 0]) rotate([0,0,90]) spacers();
}
else if (PART == "base") base();
else if (PART == "lid") translate([0, out_w, floor_t+lid_h]) rotate([180,0,0]) lid(); // printed top-down
else if (PART == "spacers") spacers();
else if (PART == "onback") {
    color("DimGray") import(cz_stl);
    // case base touches the Cardputer back (y = 0), USB-C edge 1.9 mm past its top edge
    translate([6.9, 0, 4 - pin_y]) rotate([90, 0, 0]) { base(); boards(); lid(); }
}
else if (PART == "assembled") { base(); boards(); %lid(); }
else {
    base();
    boards();
    translate([0,0,25]) lid();
    translate([0, -15, 0]) spacers();
}
