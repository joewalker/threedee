
// Dimensions of the full thing
output_length = 100;
output_width = 20;
output_height = 65;

// Width of the Laptop
surface_width = 21;

// Internal dimensions
base_height = 3;
wall_width = 3;
buttress_length = 30;
buttress_height = 30;

// Screen dimensions
border_radius = 3;
side_margin = 20;
bottom_margin = 10;

// How far apart are the sides?
gap = 10;

// The filler to grip the screen at the back
filler_length = 2;

module support(side) {
  // The base
  color("blue") {
    cube([output_length, output_width, base_height]);
  }

  // The south wall
  south_y = (output_length - (2 * wall_width) - surface_width) / 2;
  color("green") {
    translate([south_y, 0, base_height])
      cube([wall_width, output_width, output_height]);
  }

  // The north wall
  north_y = output_length - south_y - wall_width;
  color("palegreen") {
    translate([north_y, 0, base_height])
      cube([wall_width, output_width, output_height]);
  }

  // The outside wall
  color("darkgreen") {
    translate([south_y + wall_width, 0, base_height])
      cube([surface_width, wall_width, output_height]);
  }

  // The south east buttress
  color("darkred") {
    translate([south_y - buttress_length, 0, base_height])
      translate([buttress_length, 0, 0])
        rotate([90, 0, 180])
          linear_extrude(height=wall_width)
            polygon(points=[[0, 0], [0, buttress_height], [buttress_length, 0]]);
  }

  // The south west buttress
  color("red") {
    translate([south_y - buttress_length, output_width - wall_width, base_height])
      translate([buttress_length, 0, 0])
        rotate([90, 0, 180])
          linear_extrude(height=wall_width)
            polygon(points=[[0, 0], [0, buttress_height], [buttress_length, 0]]);
  }

  // The north east buttress
  color("darkorange") {
    translate([north_y + wall_width, 0, base_height])
      translate([0, wall_width, 0])
        rotate([90, 0, 0])
          linear_extrude(height=wall_width)
            polygon(points=[[0, 0], [0, buttress_height], [buttress_length, 0]]);
  }

  // The north west buttress
  color("orange") {
    translate([north_y + wall_width, output_width - wall_width, base_height])
      translate([0, wall_width, 0])
        rotate([90, 0, 0])
          linear_extrude(height=wall_width)
            polygon(points=[[0, 0], [0, buttress_height], [buttress_length, 0]]);
  }

  // The main part of the filler to grip the screen at the back
  color("darkviolet") {
    filler_x = (side == "right") ?
        north_y - filler_length :
        south_y + wall_width;
    translate([filler_x, wall_width, output_height])
      cube([filler_length, output_width - wall_width, wall_width]);
  }

  // The support for the overhang of the filler
  color("purple") {
    filler_x = (side == "right") ?
        north_y - filler_length :
        south_y + wall_width - 2.3;
    translate([filler_x, wall_width, output_height])
      rotate(a=[0, 45, 0])
        cube([wall_width, output_width - wall_width, wall_width]);
  }
}

module pair() {
  // Right hand side
  support(side="right");

  // Left hand side
  translate([output_length, (output_width * 2) + gap, 0])
    rotate([0, 0, 180])
      support(side="left");
}

pair();
