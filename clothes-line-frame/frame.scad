
main();

$fa = 1;
$fs = 0.4;

// Should be 3
plate_depth = 2;

// Should be 20
hole_depth = 20;

translate_x = -97.3;
translate_y = -122.5;

module main() {
  difference() {
    body();

    translate([ 0, 0, -5 ]) {
      linear_extrude(height = 31, center = true) {
        circle(r = 45);
      }
    }
  }

  // The section that sinks down into the hole
  *translate([ translate_x, translate_y, -hole_depth / 2 ]) {
    #linear_extrude(height = hole_depth, center = true) {
      scale([ 1.05, 1.05, 1.05 ]) {
        import("centre.svg");
      }
    }
  }
}

module body() {
  // The section that sinks down into the hole
  color("Olive") {
    translate([ translate_x, translate_y, -hole_depth / 2 ]) {
      linear_extrude(height = hole_depth, center = true) {
        scale([ 1.05, 1.05, 1.05 ]) {
          import("outline.svg");
        }
      }
    }
  }


  // The plate that rests on the top
  color("Peru") {
    translate([ 0, 0, plate_depth / 2 ]) {
      linear_extrude(height = plate_depth, center = true) {
        circle(r = 75);
      }
    }
  }
}
