// Leaf Headspace: chamber lid with air ports and BME688 pocket
// CAD drafted and rendered to STL. Not sliced or printed. Licence: CERN-OHL-P-2.0.
// Fits inside an 86 mm jar mouth with a silicone ring. PLA and PETG give off volatiles: line air-facing surfaces with PTFE tape and run blank cycles, or machine this part in PTFE.
// Revision 3 (2026-12-18): outer face of the lid is ribbed (pockets between six spokes and the barb and lead bosses);
// leaf stand has a 2.4 mm web with a stiff rim and a tapered stem. Every air-facing surface, port, groove and pocket is unchanged.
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
    // pockets in the outer face only (never into the headspace): 2.4 mm stays under every air-facing surface
    difference() {
      union() {
        translate([0, 0, -1]) difference() { cylinder(r=36.5, h=5.6); cylinder(r=21, h=6); }      // under the annular cavity
        translate([0, 0, -1]) difference() { cylinder(r=18.5, h=9.6); cylinder(r=5, h=10); }      // under the sensor post
      }
      for (a = [0:60:300]) rotate(a) translate([0, -1.5, -2]) cube([40, 3, 14]);                 // six spokes
      for (x = [-24, 24]) translate([x, 0, -2]) cylinder(d=9.8, h=14);                              // barb bosses
    }
  }
}
module leaf_stand() {
  difference() {
    union() {
      rotate_extrude($fn=96) polygon([[0, 0], [24.4, 0], [25, 0.6], [25, 3.4], [24.4, 4], [22, 4], [21.5, 2.4], [8, 2.4], [4, 7], [4, 23.9], [0, 23.9]]);
    }
    for (a=[0:45:315]) rotate(a) translate([15,0,0]) hole(8, 20);
    translate([-1,-5,11.9]) cube([2,10,20]);                               // petiole slot
  }
}

mat_scale() if (part == "chamber-lid") chamber_lid();
mat_scale() if (part == "leaf-stand") leaf_stand();
mat_scale() if (part == "all") {
  translate([50, 50, 12]) chamber_lid();
  translate([150, 50, 0]) leaf_stand();
}
