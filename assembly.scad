// ============================================================
// COMPLETE PEDAL DRIVE ASSEMBLY
// ============================================================
//
// Both subassemblies are imported as modules and positioned here.
// The lower drive leg remains part of lower_drive_unit().
//

include <parameters.scad>;
use <upper_drive_unit/assembly.scad>;
use <lower_drive_unit/assembly.scad>;

translate(upper_position)
    rotate(upper_rotation)
        upper_drive_unit(upper_pulley_center_y);

translate(lower_position)
    rotate(lower_rotation)
        lower_drive_unit();
