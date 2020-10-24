
difference() {
  union() {
    // bottom
    cylinder(r = 20, h = 5);

    translate([0, 0, 28 + 5])
      cylinder(r = 20, h = 5);

    translate([0, 0, 5])
      cylinder(r = 12, h = 28);
  }

  translate([0, 24, 0])
    cylinder(r = 19, h = 28 + 10);
}
