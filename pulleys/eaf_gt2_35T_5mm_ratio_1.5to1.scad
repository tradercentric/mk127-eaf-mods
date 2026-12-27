////////////////////////////////////////////////////////////
// GT2 PULLEY FOR EAF MOTOR - 35 TEETH (1.49:1 RATIO)
//
// Drives the 52T GT2 jacket on the MK127 coarse focus knob.
// Hardware: M3 heat-set insert, 4 mm long x 5 mm OD
//           M3 x 6 mm grub screw
// Print top face down (base cylinder pointing up).
// Units: mm
////////////////////////////////////////////////////////////

$fn = 240;


//==========================================================
// SETTINGS
//==========================================================

// Belt
teeth          = 35;
jacket_teeth   = 52;     // only used to report the ratio
pitch          = 2.0;    // GT2
belt_lane      = 7.0;    // flat toothed width, for a 6 mm belt
belt_clearance = 0.10;   // added to each side of a groove

// Flanges
flange_lip     = 1.5;    // 45 degree slope: height and width
flange_t       = 0.8;    // straight rim, top and bottom

// Base cylinder and shaft
shaft_d         = 5.0;
shaft_clearance = 0.2;   // added to the shaft diameter
base_wall       = 5.0;   // shaft hole to outside of base
hub_h           = 10.0;

// Heat-set insert
insert_d     = 4.5;      // test this size for your insert
insert_depth = 4.2;
screw_d      = 3.4;


//==========================================================
// CALCULATED
//==========================================================

od       = teeth * pitch / PI - 0.508;
flange_d = od + 2 * flange_lip;
bore_d   = shaft_d + shaft_clearance;
hub_d    = bore_d + 2 * base_wall;
teeth_z  = hub_h + flange_t + flange_lip;
total_h  = teeth_z + belt_lane + flange_lip + flange_t;

echo("Teeth =", teeth);
echo("Ratio =", jacket_teeth / teeth);
echo("Tooth OD =", od);
echo("Flange diameter =", flange_d);
echo("Base diameter =", hub_d);
echo("Total height =", total_h);


//==========================================================
// GT2 GROOVE PROFILE: [depth below OD, half width]
//==========================================================

groove = [
    [0,      0.7472],
    [0.0372, 0.6479],
    [0.1305, 0.5983],
    [0.2384, 0.5786],
    [0.3431, 0.5472],
    [0.4438, 0.5046],
    [0.5398, 0.4516],
    [0.6369, 0.3582],
    [0.7073, 0.2484],
    [0.7500, 0.1273],
    [0.7645, 0.0001]
];

groove_depth = groove[len(groove) - 1][0];

module groove_2d()
{
    n = len(groove);

    polygon(concat(
        [[od / 2 + 0.5, -(groove[0][1] + belt_clearance)]],
        [for (i = [0 : n - 1])
            [od / 2 - groove[i][0], -(groove[i][1] + belt_clearance)]],
        [for (i = [n - 1 : -1 : 0])
            [od / 2 - groove[i][0],   groove[i][1] + belt_clearance]],
        [[od / 2 + 0.5,   groove[0][1] + belt_clearance]]
    ));
}


//==========================================================
// TOOTHED SECTION
//==========================================================

module toothed_ring()
{
    translate([0, 0, teeth_z])
    linear_extrude(height = belt_lane)
    difference()
    {
        circle(d = od);

        for (i = [0 : teeth - 1])
            rotate(i * 360 / teeth)
                groove_2d();
    }
}


//==========================================================
// BASE, RIMS, SLOPES AND CORE
//==========================================================

module body()
{
    core_r  = od / 2 - groove_depth - 0.3;
    slope_z = teeth_z + belt_lane;

    rotate_extrude()
    polygon([
        [0,            0],
        [hub_d / 2,    0],
        [hub_d / 2,    hub_h],
        [flange_d / 2, hub_h],
        [flange_d / 2, hub_h + flange_t],
        [od / 2,       teeth_z],
        [core_r,       teeth_z],
        [core_r,       slope_z],
        [od / 2,       slope_z],
        [flange_d / 2, slope_z + flange_lip],
        [flange_d / 2, total_h],
        [0,            total_h]
    ]);
}


//==========================================================
// HOLES
//==========================================================

module holes()
{
    // Shaft bore
    translate([0, 0, -1])
        cylinder(d = bore_d, h = total_h + 2);

    // 0.5 mm lead-in at the base end
    translate([0, 0, -0.01])
        cylinder(d1 = bore_d + 1.02, d2 = bore_d, h = 0.51);

    // Screw hole, one side only
    translate([0, 0, hub_h / 2])
        rotate([0, 90, 0])
            cylinder(d = screw_d, h = hub_d / 2 + 1);

    // Heat-set insert hole
    translate([hub_d / 2 - insert_depth, 0, hub_h / 2])
        rotate([0, 90, 0])
            cylinder(d = insert_d, h = insert_depth + 1);
}


//==========================================================
// FINAL PULLEY
//==========================================================

difference()
{
    union()
    {
        body();
        toothed_ring();
    }

    holes();
}
