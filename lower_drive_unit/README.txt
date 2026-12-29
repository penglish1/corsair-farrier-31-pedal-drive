CORRECTED MODULAR OPENSCAD PROJECT WITH LOWER-DRIVE FAIRING

Open assembly.scad in OpenSCAD. Keep all component files in the same folder.

The original component files and assembly positions from the supplied ZIP
are retained. The only assembly change is the addition of fairing.scad.

FAIRING
- Hollow symmetric NACA 00-series section, vertically extruded.
- Semi-transparent blue appearance.
- Open at the top and bottom; the vertical belt path can continue upward
  through the open top.
- Top: Z = +30 inches relative to the waterline.
- Bottom: below the lower pulley far enough to include the pulley, assumed
  belt thickness, and specified clearance.
- Inner cavity is sized for the existing toothed pulley, a configurable
  1/16-inch belt thickness, and at least 1/8-inch clearance.

The uploaded source did not specify belt dimensions. The 1/16-inch belt
thickness is therefore an explicit starting assumption, not a verified
belt specification. Adjust belt_thickness and, if needed, the fairing
profile parameters in parameters.scad.


AXLE UPDATE
- The propeller hub, adapter flange/body and propeller-side retaining nut
  have been moved forward so the propeller hub clears the fairing's outer
  leading edge by 1/8 inch.
- The lower pulley, bearing, support and fairing positions are unchanged.
- The axle now reaches forward through the relocated propeller assembly.
- The rear (+X) shaft end has been shortened to the washer/nut stack.
- A 0.06-inch washer is included between the support and the 0.20-inch nut.
- Rear shaft end is flush with the outer face of the nut; the thread
  includes a small engagement allowance.


FAIRING SUPPORT RODS
- Added two 1/2-in threaded cross-rods running along Y through the center
  of the 2-in-wide face of the vertical support.
- Upper rod centerline is 1 inch below the fairing top.
- Lower rod centerline is 4 inches above the bottom of the vertical support (Z = -24.5 in).
- The support plate has matching clearance holes; the fairing has matching
  holes through both side walls.
- Each side of the support has a washer against the support and a nut outboard.
- Each fairing wall has an inside washer/nut pair and an outside washer/nut pair.
- Rods extend only 0.08 inch beyond the outer nuts for thread engagement.
- Hardware uses compact 1/2-in jam-nut proportions (0.20-in thick) and
  0.05-in-thick washers so both hardware stations fit between the support
  and fairing. All dimensions are configurable in parameters.scad.
- The lower support location is interpreted as 4 inches above the bottom
  of the vertical support (support_bottom), since the drive axle itself
  is horizontal.
