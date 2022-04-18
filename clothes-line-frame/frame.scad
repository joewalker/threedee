
main();

// Should be 3
plate_depth = 1;

// Should be 20
hole_depth = 5;

module main() {
  difference() {
    body();

    translate([ 0, 0, -5 ]) {
      linear_extrude(height = 31, center = true) {
        circle(r = 45);
      }
    }
  }
}

module body() {
  // The section that sinks down into the hole
  color("Olive") {
    translate([ -87, -118, -hole_depth / 2 ]) {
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
