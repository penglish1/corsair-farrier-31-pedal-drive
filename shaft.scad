// Drive axle extending forward to the relocated propeller and ending
// immediately beyond the rear washer/nut stack.

module drive_shaft()
{
    // Continuous axle through propeller hub/adapter, pulley, bearing and support.
    translate([shaft_start_x, 0, shaft_height])
    rotate([0,90,0])
    cylinder(
        d=shaft_dia,
        h=shaft_length
    );

    // Short threaded section at the rear (+X) end for washer and nut.
    translate([
        support_front,
        0,
        shaft_height
    ])
    external_thread_x(
        rear_thread_major_dia,
        rear_thread_pitch,
        rear_thread_length
    );
}
