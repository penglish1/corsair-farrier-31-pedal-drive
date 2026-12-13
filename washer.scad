// Flat washer between the support and rear retaining nut.

module rear_washer()
{
    translate([
        rear_washer_center,
        0,
        shaft_height
    ])
    rotate([0,90,0])
    difference()
    {
        cylinder(
            d=rear_washer_dia,
            h=rear_washer_thickness,
            center=true
        );

        cylinder(
            d=shaft_dia + shaft_dia_clearance,
            h=rear_washer_thickness + 0.1,
            center=true
        );
    }
}
