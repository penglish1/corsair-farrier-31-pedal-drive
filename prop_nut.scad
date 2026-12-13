// Extracted directly from the supplied source file.

module prop_nut()
{
    rear_hub_face =
        prop_center - prop_hub_length/2;

    translate([
        rear_hub_face - prop_nut_thickness/2,
        0,
        shaft_height
    ])
    rotate([0,90,0])
    difference()
    {
        cylinder(
            d=prop_nut_dia,
            h=prop_nut_thickness,
            $fn=6,
            center=true
        );

        cylinder(
            d=prop_stud_dia*0.90,
            h=prop_nut_thickness+0.1,
            center=true
        );
    }
}
