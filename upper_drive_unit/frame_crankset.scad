include <parameters.scad>;
module tube_between(a,b,d){v=b-a;L=norm(v);translate(a) rotate(a=acos(v[2]/L),v=[-v[1],v[0],0]) cylinder(d=d,h=L);}
module frame_crankset(){
 color([.62,.39,.21]) translate([0,-plank_width/2,-plank_thickness]) cube([plank_length,plank_width,plank_thickness]);
 color([.16,.36,.68]) tube_between([seat_tube_cut_x,0,0],[bb_x,0,bb_z],1.25);
 for(s=[-1,1]) color([.16,.36,.68]) tube_between([chainstay_cut_x,s*chainstay_y,0],[bb_x,s*.95,bb_z],.85);
 color([.72,.72,.75]) translate([bb_x,0,bb_z]) rotate([90,0,0]) cylinder(d=2,h=2.9,center=true);
 color([.78,.78,.80]){
  translate([bb_x,chainring_y,bb_z]) rotate([90,0,0]) difference(){cylinder(r=chainring_outer_radius,h=chainring_thickness,center=true);cylinder(r=chainring_inner_radius,h=chainring_thickness+.2,center=true);}
  for(i=[0:39]) translate([bb_x,chainring_y,bb_z]) rotate([0,-i*9,0]) translate([chainring_outer_radius+.045,0,0]) cube([.24,chainring_thickness,.17],center=true);
  for(i=[0:3]){a=90*i+45;p1=[bb_x+spider_inner_radius*cos(a),chainring_y,bb_z+spider_inner_radius*sin(a)];p2=[bb_x+spider_outer_radius*cos(a),chainring_y,bb_z+spider_outer_radius*sin(a)];tube_between(p1,p2,.28);}
  translate([bb_x,chainring_y,bb_z]) rotate([90,0,0]) cylinder(r=spider_inner_radius,h=chainring_thickness,center=true);
 }
 for(s=[-1,1]){
  a=crank_angle+(s<0?180:0); px=bb_x+crank_length*cos(a); pz=bb_z+crank_length*sin(a);
  color([.18,.18,.20]) tube_between([bb_x,s*1.65,bb_z],[px,s*1.65,pz],.55);
  color([.25,.25,.27]) tube_between([px,s*1.65,pz],[px,s*pedal_center_y,pz],.28);
  color([.20,.20,.22]) translate([px,s*pedal_center_y,pz]) cube([pedal_length_x,pedal_width_y,pedal_height_z],center=true);
 }
}
