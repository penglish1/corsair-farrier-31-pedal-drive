// ============================================================
// PEDAL DRIVE - PARENT PARAMETERS
// Units: inches
//
// The upper and lower subassemblies retain their own local
// coordinate systems. These parameters position the complete
// subassemblies relative to one another.
// ============================================================

$fn = 64;

include <upper_drive_unit/parameters.scad>;
include <lower_drive_unit/parameters.scad>;

// ------------------------------------------------------------
// Upper drive unit placement
// ------------------------------------------------------------

upper_position = [0, 0, 0];
upper_rotation = [0, 0, 0];

// ------------------------------------------------------------
// Lower drive unit placement
// ------------------------------------------------------------
//
// Upper-unit coordinates:
//   X = beam length; Y = across beam (forward +Y, aft -Y)
//   Z = vertical
//
// The aft edge of the upper U-bracket is at Y = -bracket_width_y/2.
// The lower drive leg is positioned 12 inches aft of that edge,
// then shifted 1.61 inches forward to achieve the requested clearance.
//
// The top of the lower vertical support is brought up to the
// underside tangent of the upper unit's 12 mm stationary axle.
// The complete lower unit is rotated so its propeller faces parent +Y.

lower_aft_offset_from_bracket = 12;
lower_forward_adjustment = 1.61;

lower_position_x = axle_x;
lower_position_y = -bracket_width_y/2
                   - lower_aft_offset_from_bracket
                   + lower_forward_adjustment;
lower_position_z = axle_z - axle_diameter/2 - support_top;

lower_position = [
    lower_position_x,
    lower_position_y,
    lower_position_z
];

// Local lower-unit -X is its forward/propeller direction. Rotating -90
// degrees about Z maps that direction to parent +Y (forward).
lower_rotation = [0, 0, -90];

// Align the upper pulley with the lower pulley in the same belt plane.
// The lower pulley is at local X = pulley_center; the parent rotation
// maps that location to Y = lower_position_y - pulley_center.
upper_pulley_center_y = lower_position_y - pulley_center;

// ------------------------------------------------------------
// Derived placement checks
// ------------------------------------------------------------

upper_bracket_aft_edge_y = -bracket_width_y/2;
lower_drive_leg_top_z = lower_position_z + support_top;
stationary_axle_bottom_z = axle_z - axle_diameter/2;
