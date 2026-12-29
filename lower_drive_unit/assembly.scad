//
// Lower drive unit assembly.
// Local X negative is FORWARD (propeller side); local X positive is AFT
// (thin tapered foil point). The parent rotates the complete unit -90 deg
// about Z so the propeller faces the overall assembly's forward direction.
// Internal geometry is in inches; parent calls lower_drive_unit() directly.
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

module lower_drive_unit()
{
    // Fairing is translucent so internal components remain visible in preview.
    fairing();
    fairing_supports();

    color("silver") vertical_support();
    color("silver") drive_shaft();
    color("gray") thrust_bearing();
    color("black") toothed_pulley();
    color("silver") prop_adapter();
    color("darkgray") propeller();
    color("silver") prop_nut();
    color("silver") rear_washer();
    color("silver") rear_nut();
}

// Standalone preview in millimetres, as in the original project.
inch = 25.4;
scale([inch, inch, inch])
    lower_drive_unit();
