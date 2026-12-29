// Extracted directly from the supplied source file.

module propeller_blade()
{
    hull()
    {
        translate([0,0,0])
        cube([
            prop_hub_dia,
            prop_blade_width*0.65,
            prop_blade_thickness
        ],center=true);

        translate([
            0,
            prop_blade_length*0.55,
            0
        ])
        rotate([0,0,12])
        cube([
            prop_blade_width,
            prop_blade_width*0.55,
            prop_blade_thickness
        ],center=true);

        translate([
            0,
            prop_blade_length,
            0
        ])
        rotate([0,0,20])
        cube([
            prop_blade_width*0.65,
            prop_blade_width*0.30,
            prop_blade_thickness*0.65
        ],center=true);
    }
}


module propeller()
{
    translate([
        prop_center,
        0,
        shaft_height
    ])
    rotate([0,90,0])
    union()
    {
        // Central hub
        cylinder(
            d=prop_hub_dia,
            h=prop_hub_length,
            center=true
        );

        // Two opposing blades
        for (a=[0,180])
        {
            rotate([a,0,0])
            propeller_blade();
        }
    }
}
