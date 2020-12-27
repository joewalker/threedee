
base_depth = 330;
base_width = 60;
base_thickness = 2;

slot_height = 30;
slot_wall = 4;
slot_inner_width = 5.1;

strengther_radius = 10;

//translate([ -100, 0, 0 ]) {
  support();
//}

// translate([ -200, 0, 0 ]) {
//   support_original();
// }

module support() {
  difference() {
    translate([ -base_width / 2, 0, 0 ]) {
      cube([ base_width, base_depth, slot_height ]);
    }

    translate([ -slot_inner_width / 2, slot_wall, slot_wall ]) {
      slot_depth = base_depth - (slot_wall * 2);
      cube([ slot_inner_width, slot_depth, slot_height - slot_wall + 1 ]);
    }

    cutout();

    mirror([ 1, 0, 0 ]) {
      cutout();
    }

    // Hack to enable test print 2
    translate([ -(base_width + 10) / 2, 40, -1 ]) {
      cube([ base_width + 10, base_depth, slot_height + base_thickness + 1 ]);
    }
  }
}

module cutout() {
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

module support_original() {
  translate([ -base_width / 2, 0, 0 ]) {
    cube([ base_width, base_depth, base_thickness ]);
  }

  translate([ slot_inner_width / 2, 0, 0 ]) {
    cube([ slot_wall, base_depth, slot_height ]);
  }

  translate([ (-slot_inner_width / 2) - slot_wall, 0, 0 ]) {
    cube([ slot_wall, base_depth, slot_height ]);
  }

  translate([ (-slot_inner_width / 2) - slot_wall, 0, 0 ]) {
    cube([ (slot_wall * 2) + slot_inner_width, slot_wall, slot_height ]);
  }

  translate([ (-slot_inner_width / 2) - slot_wall, base_depth - slot_wall, 0 ]) {
    cube([ (slot_wall * 2) + slot_inner_width, slot_wall, slot_height ]);
  }
}
