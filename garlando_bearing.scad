// ============================================================
// Garlando bearing cartridge, stepped profile, print-in-place
// Wrapper around Bearing_Generator.scad (Jason Koolman v1.2)
//
// Side profile (19 mm total):
//    3 mm @ dia 31   <- end
//   13 mm @ dia 36   <- collar, captured by the plates
//    3 mm @ dia 31   <- end
//
// WHY A COLLAR AND NOT A CUT:
// generated at OD 36 the ball channel reaches dia 31.55, so a
// 31 mm step would open the raceway and release the elements.
// So the bearing is generated at OD 31 (channel ends at 27.80)
// and the 36 mm band is added as a collar on top.
// ============================================================

use <Bearing_Generator.scad>   // by Koolm, included with permission - see README
include <BOSL2/std.scad>

/* [Bearing] */
bore        = 16.2;   // rod 15.9 + slip fit
step_d      = 31.0;   // narrow ends
band_d      = 36.0;   // wide middle
total_h     = 19.0;
end_h       = 3.0;    // height of each narrow end
clearance   = 0.25;   // element-to-raceway gap (ABS-CF)
element     = "ball"; // "ball" | "dumbbell" | "roller"

/* [Printing] */
// 45 deg chamfer under the collar so the step is self-supporting.
// 0 = sharp shoulder (needs a 2.5 mm annular overhang).
bottom_chamfer = 2.5;
// Chamfer the top shoulder too? Not needed for printing (it is an
// inward step), only for symmetry. Leave 0 for max plate contact.
top_chamfer = 0;

$fa = 2; $fs = 0.15;

band_h  = total_h - 2*end_h;   // 13
band_r  = band_d/2;            // 18
step_r  = step_d/2;            // 15.5
grip_r  = step_r - 0.1;        // collar bites 0.1 mm into the outer race

module collar() {
    // profile in [radius, z], collar centred on z = 0
    zb = -band_h/2;
    zt =  band_h/2;
    pts = concat(
        [[grip_r, zb]],
        bottom_chamfer > 0
            ? [[step_r, zb], [band_r, zb + bottom_chamfer]]
            : [[band_r, zb]],
        top_chamfer > 0
            ? [[band_r, zt - top_chamfer], [step_r, zt]]
            : [[band_r, zt]],
        [[grip_r, zt]]
    );
    rotate_extrude(angle = 360) polygon(pts);
}

union() {
    // bearing generated at the NARROW diameter
    ball_bearing(
        id = bore,
        od = step_d,
        width = total_h,
        flange = false,
        fd = step_d,   // asserted as defined even when flange = false
        fw = 0,
        clearance = clearance,
        ball_type = element,
        ball_spacing = 0.05,
        chamfer = 0.6
    );
    collar();
}
