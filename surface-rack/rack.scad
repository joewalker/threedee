
// Dimensions of the full thing
output_length = 70;
output_width = 40;
output_height = 60;

// Width of the Laptop
surface_width = 20;

// Internal dimensions
base_height = 2;
wall_width = 3;
buttress_length = 15;
buttress_height = 40;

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
color("lightgreen") {
  translate([north_y, 0, base_height])
    cube([wall_width, output_width, output_height]);
}

// The outside wall
color("magenta") {
  translate([south_y + wall_width, 0, base_height])
    cube([surface_width, wall_width, output_height]);
}

// The south buttress
color("red") {
  translate([south_y - buttress_length, ((output_width - wall_width) / 2), base_height])
    translate([buttress_length, 0, 0])
      rotate([90, 0, 180])
        linear_extrude(height=wall_width)
          polygon(points=[[0, 0], [0, buttress_height], [buttress_length, 0]]);
}

// The north buttress
color("orange") {
  translate([north_y + wall_width, ((output_width - wall_width) / 2), base_height])
    translate([0, wall_width, 0])
      rotate([90, 0, 0])
        linear_extrude(height=wall_width)
          polygon(points=[[0, 0], [0, buttress_height], [buttress_length, 0]]);
}
