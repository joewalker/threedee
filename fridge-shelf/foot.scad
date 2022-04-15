
include <variables.scad>;

// Add 0.1 to the perspex_thickness to allow smooth entry/exit but still grip
slot_width = perspex_thickness + 0.1;

support();

module support() {
  difference() {
    translate([ -base_width / 2, 0, 0 ]) {
      cube([ base_width, base_depth, slot_height ]);
    }

    translate([ -slot_width / 2, slot_wall, slot_wall ]) {
      slot_actual_height = slot_height - slot_wall + 1;
      cube([ slot_width, support_slot_depth, slot_actual_height ]);
    }

    side_cutout();

    mirror([ 1, 0, 0 ]) {
      side_cutout();
    }

    centre_cutout();

    // Uncomment this to print a right hand foot
    side_trim();

    // Uncomment this to print a left hand foot
    // mirror([ 1, 0, 0 ]) {
    //   side_trim();
    // }
  }
}

module side_cutout() {
  tx_x = strengther_radius + (slot_width / 2) + slot_wall;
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

module side_trim() {
  trim_offset_x = (slot_width / 2) + slot_wall;
  trim_width = (base_width / 2) - trim_offset_x;
  trim_height = base_thickness + strengther_radius;

  translate([ trim_offset_x, 0, 0 ]) {
    cube([ trim_width, base_depth, trim_height ]);
  }
}
