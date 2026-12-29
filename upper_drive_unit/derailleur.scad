include <parameters.scad>;

// Single translucent wedge representing the fully extended derailleur.
// It is forward (+Y) of the chainring/cassette and retains the established
// 45-degree upward direction away from the pedals.
//
// At the axle end, the aft-facing side is flush with the forward face of
// the 11T sprocket. The wedge extends toward the forward U-bracket (+Y).
// Its axle-parallel thickness tapers linearly from 1.75 in to 1.0 in
// over the 9-inch inclined length. Its vertical thickness stays 2 inches.
//
// Local X is the 9-inch inclined length; local Y is axle-parallel thickness;
// local Z is the 2-inch height. Rotation about Y sends +X upward and toward
// -X in the assembly. The axle line crosses 5 mm from the proximal end.
module derailleur_envelope(){
    color([0.25,0.27,0.30,0.65])
    translate([axle_x, derailleur_aft_face_y, axle_z])
        rotate([0,-135,0])
            translate([-derailleur_axle_inset,0,0])
                polyhedron(
                    points=[
                        // Proximal / axle end: 1.75 in thick in Y.
                        [0, 0, -derailleur_block_height/2],
                        [0, derailleur_block_width_at_axle, -derailleur_block_height/2],
                        [0, derailleur_block_width_at_axle, derailleur_block_height/2],
                        [0, 0, derailleur_block_height/2],
                        // Distal end: 1.0 in thick; aft side remains aligned.
                        [derailleur_block_length, 0, -derailleur_block_height/2],
                        [derailleur_block_length, derailleur_block_width_at_tip, -derailleur_block_height/2],
                        [derailleur_block_length, derailleur_block_width_at_tip, derailleur_block_height/2],
                        [derailleur_block_length, 0, derailleur_block_height/2]
                    ],
                    faces=[
                        [0,1,2,3],
                        [4,7,6,5],
                        [0,4,5,1],
                        [1,5,6,2],
                        [2,6,7,3],
                        [3,7,4,0]
                    ],
                    convexity=10
                );
}
