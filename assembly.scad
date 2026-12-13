//
// Master assembly. Component geometry and positions from the supplied
// modular project are retained; the fairing is an additional component.
//

include <parameters.scad>
include <thread.scad>
include <shaft.scad>
include <support.scad>
include <bearing.scad>
include <pulley.scad>
include <propeller.scad>
include <adapter.scad>
include <prop_nut.scad>
include <rear_nut.scad>
include <washer.scad>
include <fairing.scad>
include <fairing_supports.scad>

module assembly()
{
    // Render the fairing first so the existing components remain visible
    // through its semi-transparent wall in OpenSCAD preview.
    fairing();

    fairing_supports();

    color("silver")
    vertical_support();

    color("silver")
    drive_shaft();

    color("gray")
    thrust_bearing();

    color("black")
    toothed_pulley();

    color("silver")
    prop_adapter();

    color("darkgray")
    propeller();

    color("silver")
    prop_nut();

    color("silver")
    rear_washer();

    color("silver")
    rear_nut();
}

// Original display scaling, unchanged.
scale([inch,inch,inch])
assembly();
