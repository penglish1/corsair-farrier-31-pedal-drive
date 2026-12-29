include <parameters.scad>;
module ring_y(y,len,od,id){translate([axle_x,y,axle_z]) rotate([-90,0,0]) difference(){cylinder(d=od,h=len);translate([0,0,-.02]) cylinder(d=id,h=len+.04);}}
module hub_and_cassette(){
 color([.55,.57,.60]) ring_y(-hub_shell_width/2,hub_shell_width,hub_shell_d,hub_bore_d);
 for(s=[-1,1]){
  color([.66,.68,.70]) ring_y(s*hub_flange_offset-hub_flange_t/2,hub_flange_t,hub_flange_d,hub_bore_d);
  color([.42,.44,.47]) ring_y(s*(hub_end_spacing/2-hub_endcap_length),hub_endcap_length,hub_endcap_d,hub_bore_d);
 }
 color([.72,.72,.74]) ring_y(freehub_center_y-freehub_length/2,freehub_length,freehub_d,hub_bore_d);
 step=cassette_stack_width/(len(cassette_teeth)-1);
 for(i=[0:len(cassette_teeth)-1]){
  t=cassette_teeth[i]; pr=.5/(2*sin(180/t)); od=2*(pr+.10); y=cassette_center_y+(4-i)*step;
  color([.82,.82,.84]) translate([axle_x,y,axle_z]) rotate([-90,0,0]) difference(){cylinder(d=od,h=.055,center=true);cylinder(d=freehub_d*.72,h=.12,center=true);}
 }
}
