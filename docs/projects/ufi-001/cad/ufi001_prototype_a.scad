// UFI-001 Prototype A — parametric 600 mm tabletop concept
// Units: mm. DESIGN STUDY ONLY — not a fabrication release.
$fn=180;
base_d=600; base_h=60; overall_h=220; dome_d=220;
outer_ring_cl_d=500; inner_ring_cl_d=250;
channel_w=12; channel_h=8; aperture_d=180; optical_d=200;
cavity_depth=120; tray_x=220; tray_y=160; tray_z=45;
module annulus(od,id,h){difference(){cylinder(d=od,h=h);translate([0,0,-0.5])cylinder(d=id,h=h+1);}}
module base(){color("dimgray")difference(){cylinder(d=base_d,h=base_h);translate([0,0,8])cylinder(d=base_d-24,h=base_h);}}
module ring(d,z){color("cyan")translate([0,0,z])difference(){cylinder(d=d+channel_w,h=channel_h);translate([0,0,-0.5])cylinder(d=d-channel_w,h=channel_h+1);}}
module cassette(){color("silver")translate([0,0,base_h+18])difference(){cylinder(d=optical_d,h=cavity_depth);translate([0,0,-0.5])cylinder(d=aperture_d,h=cavity_depth+1);}}
module dome(){color([0.15,0.35,0.55,0.25])translate([0,0,base_h])cylinder(d=dome_d,h=overall_h-base_h);}
module tray(){color("orange")translate([-tray_x/2,-tray_y/2,8])cube([tray_x,tray_y,tray_z]);}
base(); ring(outer_ring_cl_d,base_h+10); ring(inner_ring_cl_d,base_h+10); cassette(); dome(); tray();
// Outer circumference pi*500=1570.8 mm; 94 px @ 60/m =1566.7 mm.
// Inner circumference pi*250=785.4 mm; 47 px @ 60/m =783.3 mm.
// 141 pixels total. Confirm strip pitch/cut points before CAD release.
