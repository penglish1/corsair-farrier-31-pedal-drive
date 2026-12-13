// Rear retaining nut on the shaft-only (+X) side of the support.

module rear_nut()
{
    translate([
        rear_nut_center,
        0,
        shaft_height
    ])
    rotate([0,90,0])
    difference()
    {
        cylinder(
            d=rear_nut_dia,
            h=rear_nut_thickness,
            $fn=6,
            center=true
        );

        cylinder(
            d=rear_thread_minor_dia,
            h=rear_nut_thickness+0.1,
            center=true
        );
    }
}
