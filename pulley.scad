// Extracted directly from the supplied source file.

module toothed_pulley()
{
    translate([
        pulley_center,
        0,
        shaft_height
    ])
    rotate([0,90,0])
    difference()
    {
        union()
        {
            cylinder(
                d=pulley_dia,
                h=pulley_width,
                center=true
            );

            // Simplified illustrative pulley teeth
            for (i=[0:pulley_teeth-1])
            {
                rotate([0,0,i*360/pulley_teeth])
                translate([
                    pulley_dia/2+0.035,
                    0,
                    0
                ])
                cube([
                    0.12,
                    0.09,
                    pulley_width
                ],center=true);
            }
        }

        cylinder(
            d=shaft_dia+0.02,
            h=pulley_width+0.1,
            center=true
        );
    }
}
