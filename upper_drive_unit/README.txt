UPPER UNIT PACKAGING STUDY
Open assembly.scad in OpenSCAD.

The existing beam/frame/crankset and U-bracket/axle dimensions are retained.
The axle is a stationary 12 mm shaft. Hub shell, flanges and end-cap envelopes
are annular rotating components around it. Freehub and cassette are separate
simplified envelopes. Cassette is stacked with 11T forward (+Y), 34T aft (-Y);
the 19T cog is provisionally aligned with the 40T chainring at Y=1.85 in.

The hub is an approximate 12x142 mm HG-compatible packaging proxy inspired by
Shimano FH-M6010, not manufacturer CAD. Except for 12 mm axle and 142 mm OLD,
dimensions are approximate. Verify physical hub/freehub/end-cap dimensions
before fabrication.

The hanger is a custom bracket-mounted placeholder, not a conventional frame
dropout. The derailleur is a simplified RD-T6000-sized envelope. Three
translucent positions illustrate a rough cage sweep, not true kinematics.
Use parameters.scad to adjust the hub, cassette chainline, hanger and sweep.


Derailleur envelope revision:
- Replaced the articulated derailleur approximation and separate hanger proxy
  with one translucent 2 x 2 x 9 inch cuboid.
- The stationary axle crosses the 2-inch-wide section, 5 mm from the near end.
- The 9-inch length rises 45 degrees above the horizontal base plane.
- Dimensions and angle are adjustable in parameters.scad.


Derailleur envelope revision: positioned at the aft (-Y) end of the cassette, angled 45 degrees upward away from the pedals. The nominal axle-parallel width remains 2 inches and is reduced only if the cassette-to-bracket gap requires it.


UPPER DRIVE UNIT 2.0 - FORWARD TAPERED DERAILLEUR ENVELOPE
- Project folder: upper_drive_unit
- Open assembly.scad in OpenSCAD.
- The derailleur wedge is forward (+Y) of the chainring and cassette.
- Its aft-facing side at the axle end is flush with the forward face of
  the smallest (11T) sprocket.
- Axle-end thickness, parallel to the axle: 1.75 inches.
- Far-end thickness tapers linearly to 1.0 inch.
- Height remains 2 inches; inclined length remains 9 inches.
- The 9-inch axis retains the established 45-degree upward angle away
  from the pedals. The axle line is 5 mm from the proximal end.
- Calculated gap between the wedge's forward side at the axle and the
  inside face of the forward U-bracket: 0.156 inches
  (4.0 mm), available for a thrust bearing and clearance.
- Other assembly components and their source files are retained.
