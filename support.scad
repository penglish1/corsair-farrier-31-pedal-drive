// Extracted directly from the supplied source file.

module vertical_support()
{
    translate([
        -support_width/2,
        -support_depth/2,
        support_bottom
    ])
    difference()
    {
        cube([
            support_width,
            support_depth,
            support_top-support_bottom
        ]);

        // Horizontal shaft hole
        translate([
            support_width/2,
            support_depth/2,
            shaft_height-support_bottom
        ])
        rotate([0,90,0])
        cylinder(
            d=shaft_dia+0.02,
            h=support_width+0.1,
            center=true
        );

        // Two 1/2-in fairing support rod holes through the 1-in depth.
        // Both are centered on the 2-in-wide side face (X=0).
        for (zpos = [fairing_support_top_z, fairing_support_bottom_z])
        {
            translate([
                support_width/2,
                support_depth/2,
                zpos-support_bottom
            ])
            rotate([90,0,0])
            cylinder(
                d=fairing_support_rod_dia+0.02,
                h=support_depth+0.1,
                center=true
            );
        }
    }
}
