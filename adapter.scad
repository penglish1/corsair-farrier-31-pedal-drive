// Extracted directly from the supplied source file.



module prop_adapter()
{
    // Adapter body, extending forward from flange
    translate([
        adapter_flange_x + adapter_flange_thickness
            + adapter_body_length/2,
        0,
        shaft_height
    ])
    rotate([0,90,0])
    difference()
    {
        cylinder(
            d=adapter_body_dia,
            h=adapter_body_length,
            center=true
        );

        cylinder(
            d=shaft_dia+0.01,
            h=adapter_body_length+0.1,
            center=true
        );
    }

    // Adapter flange
    translate([
        adapter_flange_x + adapter_flange_thickness/2,
        0,
        shaft_height
    ])
    rotate([0,90,0])
    difference()
    {
        cylinder(
            d=adapter_flange_dia,
            h=adapter_flange_thickness,
            center=true
        );

        cylinder(
            d=shaft_dia+0.01,
            h=adapter_flange_thickness+0.1,
            center=true
        );
    }

    // 1/4-inch threaded stud extending rearward
    translate([
        adapter_flange_x,
        0,
        shaft_height
    ])
    rotate([0,-90,0])
    external_thread_x(
        prop_stud_dia,
        prop_stud_pitch,
        prop_stud_length
    );
}
