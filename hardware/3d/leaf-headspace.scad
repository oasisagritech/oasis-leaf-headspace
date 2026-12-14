// Leaf Headspace: chamber lid with air ports and BME688 pocket
// CAD drafted and rendered to STL. Not sliced or printed. Licence: CERN-OHL-P-2.0.
// Fits inside an 86 mm jar mouth with a silicone ring. PLA and PETG give off volatiles: line air-facing surfaces with PTFE tape and run blank cycles, or machine this part in PTFE.
include <oasis_lib.scad>
part = "all";  // "all" or one of: chamber-lid, leaf-stand
jar_id = 82;
module chamber_lid() {
  difference() {
    union() {
      cylinder(d=jar_id + 14, h=5);
      translate([0,0,4.9]) cylinder(d=jar_id - 0.6, h=10);
      for (x=[-24, 24]) translate([x, 0, -12]) cylinder(d=9, h=12);      // hose barbs
    }
    translate([0,0,7]) difference() { cylinder(d=jar_id - 6, h=20); cylinder(d=jar_id - 40, h=20); }
    translate([0,0,8]) difference() { cylinder(d=jar_id + 1, h=3.2); cylinder(d=jar_id - 4, h=3.2); }  // ring groove
    for (x=[-24, 24]) translate([x, 0, 0]) hole(5, 60);
    translate([-7, -7, 11]) cube([14, 14, 8]);                            // sensor pocket
    translate([0, 0, 0]) hole(3.2, 60);                                   // sensor lead
  }
}
module leaf_stand() { difference() { cylinder(d=50, h=4); for (a=[0:45:315]) rotate(a) translate([15,0,0]) hole(8, 20); } translate([0,0,3.9]) difference() { cylinder(d=8, h=20); translate([-1,-5,8]) cube([2,10,20]); } }

if (part == "chamber-lid") chamber_lid();
if (part == "leaf-stand") leaf_stand();
if (part == "all") {
  translate([50, 50, 12]) chamber_lid();
  translate([150, 50, 0]) leaf_stand();
}
