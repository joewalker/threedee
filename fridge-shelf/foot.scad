
base_depth = 330;
base_width = 60;
base_thickness = 2.5;

slot_height = 30;
slot_wall = 4;
slot_inner_width = 5.1;

strengther_radius = 10;
end_depth = 40;
centre_slot_height = 5;

support();

module support() {
  difference() {
    translate([ -base_width / 2, 0, 0 ]) {
      cube([ base_width, base_depth, slot_height ]);
    }

    translate([ -slot_inner_width / 2, slot_wall, slot_wall ]) {
      slot_depth = base_depth - (slot_wall * 2);
      cube([ slot_inner_width, slot_depth, slot_height - slot_wall + 1 ]);
    }

    side_cutout();

    mirror([ 1, 0, 0 ]) {
      side_cutout();
    }

    centre_cutout();
  }
}

module side_cutout() {
  tx_x = strengther_radius + (slot_inner_width / 2) + slot_wall;
  tx_z = strengther_radius + base_thickness;
  translate([ tx_x, -1, tx_z ]) {
    rotate(-90, [1, 0, 0]) {
      linear_extrude(height = base_depth + 2) {
        circle(r = strengther_radius);
        translate([ 0, -base_width + strengther_radius, 0 ]) {
          square([ base_width, base_width ]);
        }
        translate([ -strengther_radius, -base_width, 0 ]) {
          square([ base_width, base_width ]);
        }
      }
    }
  }
}

module centre_cutout() {
  translate([ -(base_width / 2), end_depth, centre_slot_height + slot_wall ]) {
    cube([ base_width, base_depth - (end_depth * 2) , slot_height + slot_wall ]);
  }
}
