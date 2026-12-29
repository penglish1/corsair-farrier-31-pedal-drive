// Global parameters and assembly positions for the modular propulsion model.

//
// HUMAN-POWERED BOAT PROPULSION
// Complete assembly - conceptual model
//
// Units: inches internally, converted to mm for display
//
// Coordinate system:
//   X negative = FORWARD / propeller side
//   X positive = AFT / thin tapered trailing point of the foil
//   Z positive = above waterline
//   Waterline = Z 0
//
// The parent assembly rotates this complete unit -90 degrees about Z,
// so the propeller side faces the parent assembly's forward (+Y) direction.
//

$fn = 64;

inch = 25.4;

// --------------------------------------------------
// GENERAL PARAMETERS
// --------------------------------------------------

// Vertical support
support_width = 2;
support_depth = 1;
support_bottom = -24.5;
support_top = 60;
shaft_height = -24;

// Drive shaft
shaft_dia = 5/16;
shaft_dia_clearance = 0.02;

// Rear shaft thread and retaining hardware
rear_thread_major_dia = 5/16;
rear_thread_minor_dia = 0.275;
rear_thread_pitch = 1/24;
rear_washer_dia = 0.625;
rear_washer_thickness = 0.06;
rear_nut_dia = 0.50;
rear_nut_thickness = 0.20;
rear_thread_engagement = 0.22;

// Thrust bearing
bearing_dia = 0.75;
bearing_width = 0.50;

// Pulley
pulley_dia = 2.0;
pulley_width = 1.0;
pulley_teeth = 24;

// Propeller
prop_diameter = 16;
prop_hub_dia = 0.75;
prop_hub_length = 0.75;
prop_blade_length = 7.625;
prop_blade_width = 1.4;
prop_blade_thickness = 0.20;

// Prop adapter
adapter_body_dia = 0.625;
adapter_body_length = 0.75;
adapter_flange_dia = 1.0;
adapter_flange_thickness = 0.12;

// Adapter stud
prop_stud_dia = 0.25;
prop_stud_length = 1.0;
prop_stud_pitch = 1/28;

// Propeller-side retaining nut
prop_nut_dia = 0.40;
prop_nut_thickness = 0.20;


// --------------------------------------------------
// ASSEMBLY POSITIONS
// --------------------------------------------------

support_aft = support_width/2;
support_forward = -support_width/2;

// Bearing and pulley are on the forward (propeller) side of the support.
bearing_center = support_forward - bearing_width/2;

pulley_center =
    support_forward - bearing_width - pulley_width/2;

// --------------------------------------------------
// FAIRING PARAMETERS
// --------------------------------------------------

// The supplied project does not define a belt. These are configurable
// starting assumptions: 1/16-in belt thickness and 1/8-in minimum
// clearance between the belt envelope and the inside of the fairing.
belt_thickness = 1/16;
fairing_clearance = 1/8;

// The existing pulley teeth extend slightly beyond the 2-in pulley body.
// This approximates the maximum toothed diameter from pulley.scad.
pulley_tooth_diameter = pulley_dia + 2*(0.035 + 0.06);

// Inner NACA section is made slightly fuller than the nominal envelope
// so the 1/8-in minimum clearance is maintained across the pulley's
// full 1-in axial width, not just at its center plane.
fairing_inner_thickness_ratio = 0.284;
fairing_wall_thickness = 3/16;
fairing_chord = (
    pulley_tooth_diameter
    + 2*belt_thickness
    + 2*fairing_clearance
) / 0.28;

// Place the maximum-thickness station (30% chord) at the pulley center.
fairing_leading_edge_x = pulley_center - 0.30*fairing_chord;

// Extend below the pulley enough to enclose its belt and clearance envelope.
// Top is 30 inches above the waterline, as requested.
fairing_bottom = shaft_height
    - pulley_tooth_diameter/2
    - belt_thickness
    - fairing_clearance;
fairing_top = 30;

// Number of points used to describe each NACA surface.
fairing_profile_samples = 100;


// Move the propeller hub forward until its pulley-facing hub face clears
// the fairing's outer NACA leading edge by 1/8 inch.
prop_center =
    fairing_leading_edge_x
    - fairing_wall_thickness
    - 1/8
    - prop_hub_length/2;

// Aft washer sits directly against the aft (+X) face of the support.
// The retaining nut follows the washer; the shaft ends flush with the nut.
rear_washer_center =
    support_aft + rear_washer_thickness/2;
rear_nut_center =
    support_aft + rear_washer_thickness
    + rear_nut_thickness/2;
rear_shaft_end =
    support_aft + rear_washer_thickness
    + rear_nut_thickness;

// Prop adapter flange is against the aft-facing (+X) face of the
// relocated propeller hub. The pulley remains on the forward side of the support.
adapter_flange_x =
    prop_center + prop_hub_length/2;

// Main shaft begins just beyond the propeller hub's outer face and ends
// at the rear retaining hardware.
shaft_start_x = prop_center - prop_hub_length/2 - 0.10;
shaft_length = rear_shaft_end - shaft_start_x;
rear_thread_length = rear_washer_thickness
    + rear_nut_thickness
    + rear_thread_engagement;


// --------------------------------------------------
// FAIRING SUPPORT RODS AND HARDWARE
// --------------------------------------------------

// Two 1/2-in threaded cross-rods run through the center of the 2-in
// wide face of the vertical support, parallel to the Y axis.
fairing_support_rod_dia = 1/2;
fairing_support_rod_pitch = 1/13;

// Use compact 1/2-in jam nuts and washers so the support-side and
// fairing-side hardware fit in the available gap.
fairing_support_nut_dia = 3/4;
fairing_support_nut_thickness = 0.20;
fairing_support_nut_minor_dia = 0.44;
fairing_support_washer_od = 7/8;
fairing_support_washer_id = 0.52;
fairing_support_washer_thickness = 0.05;
fairing_support_thread_engagement = 0.08;

// Upper rod is one inch below the top of the fairing.
// Lower rod is four inches above the bottom of the vertical support/shaft.
fairing_support_top_z = fairing_top - 1;
fairing_support_bottom_z = support_bottom + 4;

// The rods cross the fairing at X=0, the center of the support's 2-in face.
// Calculate the local inner NACA half-thickness at that X station.
fairing_support_u = (0 - fairing_leading_edge_x) / fairing_chord;
fairing_support_inner_y =
    5 * fairing_inner_thickness_ratio * fairing_chord *
    (
        0.2969 * sqrt(fairing_support_u)
        - 0.1260 * fairing_support_u
        - 0.3516 * pow(fairing_support_u, 2)
        + 0.2843 * pow(fairing_support_u, 3)
        - 0.1036 * pow(fairing_support_u, 4)
    );

// The NACA profile is offset outward by the fairing wall thickness.
fairing_support_outer_y =
    fairing_support_inner_y + fairing_wall_thickness;

// Rods protrude past the outside washer and nut by a short thread allowance.
fairing_support_rod_end_y =
    fairing_support_outer_y
    + fairing_support_washer_thickness
    + fairing_support_nut_thickness
    + fairing_support_thread_engagement;

fairing_support_rod_length = 2 * fairing_support_rod_end_y;
