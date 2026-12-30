$fn=64;
// inches; X along beam, Y across beam (forward +Y), Z vertical
plank_length=96; plank_width=9.25; plank_thickness=1.5;
seat_tube_cut_x=21.546608; chainstay_cut_x=1; bb_x=8.368422; bb_z=12.984044;
chainstay_y=2.65; crank_length=175/25.4; chainring_teeth=40; chain_pitch=.5;
chainring_pitch_radius=chain_pitch/(2*sin(180/chainring_teeth));
chainring_outer_radius=chainring_pitch_radius+.16; chainring_inner_radius=chainring_pitch_radius-.34;
chainring_thickness=.12; chainring_y=1.85; spider_inner_radius=.72;
spider_outer_radius=chainring_inner_radius-.12; pedal_width_y=110/25.4;
pedal_length_x=100/25.4; pedal_height_z=25/25.4; crank_end_y=1.65;
pedal_center_y=crank_end_y+pedal_width_y/2; crank_angle=45;
// Existing U bracket / stationary axle
bracket_x_outer=-6; bracket_depth_x=6; bracket_width_y=9.25; bracket_height_z=6;
bracket_wall=5/25.4; axle_x=-3; axle_z=2; axle_diameter=12/25.4;
axle_forward_projection=2; axle_aft_projection=24;
// Upper belt pulley: 2:1 diameter and tooth-count ratio to lower pulley.
upper_pulley_dia=4.0;
upper_pulley_width=1.0;
upper_pulley_teeth=48;
upper_pulley_tooth_radial=.12;
upper_pulley_tooth_width=.09;
upper_pulley_tooth_offset=.07;
upper_pulley_bore_dia=axle_diameter+.01;
// Approximate 12x142 HG hub envelope; noncritical dimensions are packaging estimates
hub_shell_d=2.30; hub_shell_width=2.45; hub_flange_d=2.10;
hub_flange_t=.12; hub_flange_offset=.90; hub_end_spacing=142/25.4;
hub_endcap_d=.72; hub_endcap_length=.20; hub_bore_d=axle_diameter+.01;
// Freehub and cassette; 11T forward (+Y), 34T aft (-Y)
freehub_d=1.30; freehub_length=1.35; freehub_center_y=.72;
cassette_stack_width=1.45; cassette_teeth=[11,13,15,17,19,21,23,26,30,34];
cassette_center_y=1.85; // provisional 19T chainline
// Forward-mounted tapered derailleur packaging envelope.
// Its aft-facing side is flush with the forward face of the 11T sprocket.
derailleur_block_width_at_axle=1.75;  // thickness parallel to axle (in)
derailleur_block_width_at_tip=1.0;    // thickness at far end (in)
derailleur_block_height=2.0;          // constant height (in)
derailleur_block_length=9.0;          // length along inclined axis (in)
derailleur_axle_inset=5/25.4;         // axle line from proximal end

// 11T is the forward-most sprocket (+Y). Cog centers are evenly spaced
// in this simplified cassette model; each sprocket envelope is 0.055 in thick.
cassette_cog_step=cassette_stack_width/(len(cassette_teeth)-1);
cassette_11t_center_y=cassette_center_y+4*cassette_cog_step;
cassette_11t_forward_face_y=cassette_11t_center_y+0.055/2;

// The wedge begins at the forward face of the 11T sprocket and extends +Y.
// The remaining distance to the inside of the forward U-bracket is available
// for the thrust bearing / its running clearance.
derailleur_aft_face_y=cassette_11t_forward_face_y;
derailleur_forward_bracket_inner_y=bracket_width_y/2-bracket_wall;
derailleur_bearing_gap=derailleur_forward_bracket_inner_y
                       -derailleur_aft_face_y-derailleur_block_width_at_axle;
