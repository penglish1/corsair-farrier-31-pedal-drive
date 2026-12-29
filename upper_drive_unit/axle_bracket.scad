include <parameters.scad>;
module axle_bracket(){
 color([.68,.69,.72]){
  translate([bracket_x_outer,-bracket_width_y/2,-plank_thickness-bracket_wall]) cube([bracket_depth_x,bracket_width_y,bracket_wall]);
  translate([bracket_x_outer,-bracket_width_y/2,-plank_thickness]) cube([bracket_depth_x,bracket_wall,bracket_height_z]);
  translate([bracket_x_outer,bracket_width_y/2-bracket_wall,-plank_thickness]) cube([bracket_depth_x,bracket_wall,bracket_height_z]);
 }
}
module stationary_axle(){color([.78,.78,.80]) translate([axle_x,-bracket_width_y/2-axle_aft_projection,axle_z]) rotate([-90,0,0]) cylinder(d=axle_diameter,h=bracket_width_y+axle_aft_projection+axle_forward_projection);}
