//
// Semi-transparent hollow fairing around the lower pulley and vertical belt run.
// The inner section is a symmetric NACA 00-series profile in the XY plane.
// A constant-thickness offset forms the outer skin; the section is extruded
// vertically along Z. The interior remains open through the top and bottom.
//

function naca_half_thickness(u, thickness_ratio, chord) =
    5 * thickness_ratio * chord *
    (
        0.2969 * sqrt(u)
        - 0.1260 * u
        - 0.3516 * pow(u, 2)
        + 0.2843 * pow(u, 3)
        - 0.1036 * pow(u, 4)
    );

function naca_symmetric_points(thickness_ratio, chord, leading_edge_x, samples) =
    concat(
        [
            for (i = [0:samples])
                let(u = i/samples)
                [
                    leading_edge_x + u*chord,
                    naca_half_thickness(u, thickness_ratio, chord)
                ]
        ],
        [
            for (i = [samples:-1:0])
                let(u = i/samples)
                [
                    leading_edge_x + u*chord,
                    -naca_half_thickness(u, thickness_ratio, chord)
                ]
        ]
    );

module fairing()
{
    color([0.12, 0.62, 0.82, 0.30])
    difference()
    {
        translate([0, 0, fairing_bottom])
        linear_extrude(
            height = fairing_top - fairing_bottom,
            convexity = 10
        )
        difference()
        {
            // Outer skin formed by offsetting the inner NACA section.
            offset(delta = fairing_wall_thickness)
            polygon(
                points = naca_symmetric_points(
                    fairing_inner_thickness_ratio,
                    fairing_chord,
                    fairing_leading_edge_x,
                    fairing_profile_samples
                )
            );

            // Hollow interior, open through the top and bottom.
            polygon(
                points = naca_symmetric_points(
                    fairing_inner_thickness_ratio,
                    fairing_chord,
                    fairing_leading_edge_x,
                    fairing_profile_samples
                )
            );
        }

        // Cross holes for the threaded support rods. These pass through
        // both side walls along Y at the center of the 2-in support face.
        for (zpos = [fairing_support_top_z, fairing_support_bottom_z])
        {
            translate([0, 0, zpos])
            rotate([90,0,0])
            cylinder(
                d=fairing_support_rod_dia+0.02,
                h=4,
                center=true
            );
        }
    }
}
