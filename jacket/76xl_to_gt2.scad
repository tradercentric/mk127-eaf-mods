////////////////////////////////////////////////////////////
// XL -> GT2 ADAPTER
//
// INNER:
//   17T XL female profile
//   XL pitch = 5.08 mm
//
// OUTER:
//   52T GT2-style trapezoidal teeth
//   GT2 pitch = 2.00 mm
//
// Height = 12 mm
////////////////////////////////////////////////////////////

$fn = 240;


//==========================================================
// GENERAL
//==========================================================

height = 20;


//==========================================================
// INNER 17T XL PROFILE
//==========================================================

xl_teeth = 17;
xl_pitch = 5.08;

xl_root_diameter = 24.2;

xl_tip_width   = 2.0;
xl_flank_angle = 25;


// XL pitch diameter
xl_pitch_diameter =
    xl_teeth * xl_pitch / PI;


// XL outside diameter
xl_outside_diameter =
    xl_pitch_diameter - 0.808;


// XL tooth height
xl_tooth_height =
    (xl_outside_diameter -
     xl_root_diameter) / 2;


// XL tooth base width
xl_base_width =
    xl_tip_width +
    2 * xl_tooth_height *
    tan(xl_flank_angle);


//==========================================================
// OUTER GT2 PROFILE
//==========================================================

gt2_teeth = 52;
gt2_pitch = 2.0;


// GT2 pitch diameter
gt2_pitch_diameter =
    gt2_teeth * gt2_pitch / PI;


// Approximate GT2 pulley OD
gt2_outside_diameter =
    gt2_pitch_diameter - 0.508;


// Radial height of external teeth
gt2_tooth_height = 0.76;


// Root diameter under GT2 teeth
gt2_root_diameter =
    gt2_outside_diameter -
    2 * gt2_tooth_height;


// Trapezoidal tooth dimensions
//
// Adjust these two values if you want
// narrower/wider teeth.
//
gt2_tip_width  = 0.75;
gt2_base_width = 1.20;


// Small overlap into root cylinder
gt2_overlap = 0.12;


//==========================================================
// CHECK WALL THICKNESS
//==========================================================

minimum_wall =
    (gt2_root_diameter -
     xl_outside_diameter) / 2;


echo("--------------------------------");
echo("INNER XL");
echo("--------------------------------");

echo("XL teeth =", xl_teeth);
echo("XL pitch =", xl_pitch);
echo("XL pitch diameter =", xl_pitch_diameter);
echo("XL outside diameter =", xl_outside_diameter);
echo("XL root diameter =", xl_root_diameter);
echo("XL tooth height =", xl_tooth_height);


echo("--------------------------------");
echo("OUTER GT2");
echo("--------------------------------");

echo("GT2 teeth =", gt2_teeth);
echo("GT2 pitch =", gt2_pitch);
echo("GT2 pitch diameter =", gt2_pitch_diameter);
echo("GT2 root diameter =", gt2_root_diameter);
echo("GT2 outside diameter =", gt2_outside_diameter);
echo("GT2 tooth height =", gt2_tooth_height);
echo("Minimum wall =", minimum_wall);


//==========================================================
// INNER XL TOOTH
//==========================================================

module xl_tooth()
{
    overlap = 0.15;

    polygon(points = [

        [-overlap,
         -xl_base_width / 2],

        [-overlap,
          xl_base_width / 2],

        [xl_tooth_height,
          xl_tip_width / 2],

        [xl_tooth_height,
         -xl_tip_width / 2]
    ]);
}


//==========================================================
// COMPLETE 17T XL SHAPE
// This gets SUBTRACTED from the adapter.
//==========================================================

module xl_gear()
{
    union()
    {
        cylinder(
            d = xl_root_diameter,
            h = height + 2
        );

        for(i = [0 : xl_teeth - 1])
        {
            rotate([
                0,
                0,
                i * 360 / xl_teeth
            ])

            translate([
                xl_root_diameter / 2,
                0,
                0
            ])

            linear_extrude(
                height = height + 2
            )

            xl_tooth();
        }
    }
}


//==========================================================
// ONE OUTER GT2 TRAPEZOID TOOTH
//==========================================================

module gt2_tooth()
{
    polygon(points = [

        // root-left
        [
            -gt2_overlap,
            -gt2_base_width / 2
        ],

        // root-right
        [
            -gt2_overlap,
             gt2_base_width / 2
        ],

        // tip-right
        [
            gt2_tooth_height,
             gt2_tip_width / 2
        ],

        // tip-left
        [
            gt2_tooth_height,
            -gt2_tip_width / 2
        ]
    ]);
}


//==========================================================
// COMPLETE OUTER 52T GT2 PROFILE
//==========================================================

module gt2_outer()
{
    union()
    {
        // Cylinder at bottom of GT2 teeth
        cylinder(
            d = gt2_root_diameter,
            h = height
        );


        // Add 52 trapezoidal teeth
        for(i = [0 : gt2_teeth - 1])
        {
            rotate([
                0,
                0,
                i * 360 / gt2_teeth
            ])

            translate([
                gt2_root_diameter / 2,
                0,
                0
            ])

            linear_extrude(
                height = height
            )

            gt2_tooth();
        }
    }
}


//==========================================================
// FINAL ADAPTER
//
// Outer GT2 pulley
// MINUS
// Inner XL gear
//==========================================================

difference()
{
    gt2_outer();

    translate([0, 0, -1])
        xl_gear();
}