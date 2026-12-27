$fn=500;

module jacket() {
difference() {
hull(){
  translate([0,0,7])cylinder(h=45, d=69);
  translate([0,153.5/2,7])cylinder(h=40, d=30);
}
translate([0,100,25])cube([40,40,50],center=true);
}
}

module mk127base()
{
  union(){
    cylinder(h=12, d=145.5);
    translate([0,0,12])cylinder(h=28, d=153.5);
    translate([0,0,40])cylinder(h=20, d=59);
    translate([0,58,40])cylinder(h=20, d=25);
  }
}

module shell()
{
  difference() {
    difference() {
      jacket();
      mk127base();
    }

    hull() {
      translate([0,0,5])cylinder(h=50, d=59);
      translate([0,58,5])cylinder(h=50, d=29);
    }
  }
}

difference() {
  
  shell();

  translate([0,80,25])rotate([90,0,0])cylinder(h=20,d=5.8, center=true);
  translate([0,80,15])rotate([90,0,0])cylinder(h=20,d=5.8, center=true);

  translate([0,-30,46])rotate([90,0,0])cylinder(h=20,d=6.8, center=true);
}


