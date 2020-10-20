
// Dimensions of the full thing
output_length = 70;
output_width = 40;
output_height = 60;

// Width of the Laptop
surface_width = 20;

// Internal dimensions
base_height = 2;
wall_width = 3;
buttress_length = 10;
buttress_height = 30;

// The base
cube([output_length, output_width, base_height]);

// The south wall
south_y = (output_length - (2 * wall_width) - surface_width) / 2;
translate([south_y, 0, base_height])
  cube([wall_width, output_width, output_height]);

// The north wall
north_y = output_length - south_y;
translate([north_y, 0, base_height])
  cube([wall_width, output_width, output_height]);

// The outside wall
translate([south_y, 0, base_height])
  cube([surface_width + (2 * wall_width), wall_width, output_height]);

// The south buttress
translate([south_y - buttress_length, ((output_width - wall_width) / 2), base_height])
  cube([buttress_length, wall_width, buttress_height]);

// The north buttress
translate([north_y + wall_width, ((output_width - wall_width) / 2), base_height])
  cube([buttress_length, wall_width, buttress_height]);
