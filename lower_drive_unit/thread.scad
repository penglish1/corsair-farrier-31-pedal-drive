// Extracted directly from the supplied source file.

module external_thread_x(dia, pitch, length)
{
    rotate([0,90,0])
    union()
    {
        cylinder(
            d=dia*0.88,
            h=length
        );

        linear_extrude(
            height=length,
            twist=360*length/pitch,
            slices=ceil(length/pitch*24)
        )
        polygon(points=[
            [dia*0.40,0],
            [dia*0.52,0],
            [dia*0.52,pitch*0.25],
            [dia*0.40,pitch*0.25]
        ]);
    }
}
