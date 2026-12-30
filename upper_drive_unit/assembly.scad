// Upper drive unit assembly.
// All geometry remains in inches. The parent assembly positions this module.

include <parameters.scad>;
use <frame_crankset.scad>;
use <axle_bracket.scad>;
use <hub_cassette.scad>;
use <derailleur.scad>;
use <pulley.scad>;

module upper_drive_unit(pulley_center_y=0)
{
    frame_crankset();
    axle_bracket();
    stationary_axle();
    hub_and_cassette();
    derailleur_envelope();
    upper_toothed_pulley(pulley_center_y);
}

// Standalone preview when this file is opened directly.
upper_drive_unit();
