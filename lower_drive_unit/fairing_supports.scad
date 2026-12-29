//
// Two transverse 1/2-in threaded rods supporting the fairing.
// Rod axis is Y; each rod passes through the vertical support and both
// fairing side walls. Hardware is placed on both sides of the support
// and on the inside/outside faces of each fairing wall.
//

module external_thread_y(dia, pitch, length)
{
    rotate([-90,0,0])
    union()
    {
        cylinder(d=dia*0.88, h=length);

        linear_extrude(
            height=length,
            twist=360*length/pitch,
            slices=ceil(length/pitch*3)
        )
        polygon(points=[
            [dia*0.40,0],
            [dia*0.52,0],
            [dia*0.52,pitch*0.25],
            [dia*0.40,pitch*0.25]
        ]);
    }
}

module fairing_support_washer(y_center, zpos)
{
    translate([0, y_center, zpos])
    rotate([90,0,0])
    difference()
    {
        cylinder(
            d=fairing_support_washer_od,
            h=fairing_support_washer_thickness,
            center=true
        );
        cylinder(
            d=fairing_support_washer_id,
            h=fairing_support_washer_thickness+0.05,
            center=true
        );
    }
}

module fairing_support_nut(y_center, zpos)
{
    translate([0, y_center, zpos])
    rotate([90,0,0])
    difference()
    {
        cylinder(
            d=fairing_support_nut_dia,
            h=fairing_support_nut_thickness,
            center=true,
            $fn=6
        );
        cylinder(
            d=fairing_support_nut_minor_dia,
            h=fairing_support_nut_thickness+0.05,
            center=true
        );
    }
}

module one_fairing_support_rod(zpos)
{
    // Full-length threaded cross rod, with a small protrusion beyond
    // the outer nut on each side.
    translate([0, -fairing_support_rod_end_y, zpos])
    external_thread_y(
        fairing_support_rod_dia,
        fairing_support_rod_pitch,
        fairing_support_rod_length
    );

    // Support-side hardware: washer bears on support; nut sits outboard.
    for (side = [-1, 1])
    {
        fairing_support_washer(
            side*(support_depth/2 + fairing_support_washer_thickness/2),
            zpos
        );
        fairing_support_nut(
            side*(support_depth/2
                + fairing_support_washer_thickness
                + fairing_support_nut_thickness/2),
            zpos
        );

        // Fairing inner face hardware: washer bears on inner fairing face,
        // nut is inboard of the washer.
        fairing_support_washer(
            side*(fairing_support_inner_y
                - fairing_support_washer_thickness/2),
            zpos
        );
        fairing_support_nut(
            side*(fairing_support_inner_y
                - fairing_support_washer_thickness
                - fairing_support_nut_thickness/2),
            zpos
        );

        // Fairing outer face hardware: washer bears on outer face,
        // nut sits outboard and rod ends just beyond it.
        fairing_support_washer(
            side*(fairing_support_outer_y
                + fairing_support_washer_thickness/2),
            zpos
        );
        fairing_support_nut(
            side*(fairing_support_outer_y
                + fairing_support_washer_thickness
                + fairing_support_nut_thickness/2),
            zpos
        );
    }
}

module fairing_supports()
{
    color("silver")
    {
        one_fairing_support_rod(fairing_support_top_z);
        one_fairing_support_rod(fairing_support_bottom_z);
    }
}
