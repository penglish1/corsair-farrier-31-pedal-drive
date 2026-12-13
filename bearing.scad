// Extracted directly from the supplied source file.

module thrust_bearing()
{
    translate([
        bearing_center,
        0,
        shaft_height
    ])
    rotate([0,90,0])
    difference()
    {
        cylinder(
            d=bearing_dia,
            h=bearing_width,
            center=true
        );

        cylinder(
            d=shaft_dia+0.02,
            h=bearing_width+0.1,
            center=true
        );
    }
}
