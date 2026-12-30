// Upper toothed pulley mounted on the stationary 12 mm axle.
// The pulley is modeled as a freely rotating annular component.
// Tooth count and diameter are both doubled relative to the lower pulley,
// preserving the same simplified circumferential tooth spacing.

include <parameters.scad>;

module upper_toothed_pulley(center_y)
{
    color([0.30, 0.32, 0.35])
    translate([axle_x, center_y, axle_z])
    rotate([-90, 0, 0])
    difference()
    {
        union()
        {
            cylinder(
                d=upper_pulley_dia,
                h=upper_pulley_width,
                center=true
            );

            for (i=[0:upper_pulley_teeth-1])
            {
                rotate([0, 0, i*360/upper_pulley_teeth])
                translate([
                    upper_pulley_dia/2 + upper_pulley_tooth_offset,
                    0,
                    0
                ])
                cube([
                    upper_pulley_tooth_radial,
                    upper_pulley_tooth_width,
                    upper_pulley_width
                ], center=true);
            }
        }

        cylinder(
            d=upper_pulley_bore_dia,
            h=upper_pulley_width+0.1,
            center=true
        );
    }
}
