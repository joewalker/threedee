
include <variables.scad>;

bracket();

module bracket() {
  bracket_width = slot_inner_width + (slot_wall * 4);
  bracket_height = slot_wall * 4;
  bracket_depth = shelf_depth + (slot_wall * 2);

  difference() {
    // main section from which we cut holes
    translate([ -(bracket_width / 2), 0, 0 ]) {
      cube([ bracket_width, bracket_depth, bracket_height ]);
    }

    // vertical support
    support_slot_offset = -support_height + slot_wall;
    translate([ -(slot_inner_width / 2), slot_wall, support_slot_offset ]) {
      cube([ slot_inner_width, support_slot_depth, support_height ]);
    }

    // left hand shelf
    translate([ -shelf_width + (shelf_overlap / 2), slot_wall, slot_wall * 2 ]) {
      // cube z should be slot_inner_width but we don't want a bridge
      cube([ shelf_width, shelf_depth, 100 ]);
    }

    // right hand shelf
    translate([ - (shelf_overlap / 2), slot_wall, slot_wall * 3 ]) {
      cube([ shelf_width, shelf_depth, slot_inner_width ]);
    }
  }

  translate([ -bracket_width / 2, slot_wall, bracket_height - block_radius ]) {
    block();
  }
  translate([ -bracket_width / 2, bracket_depth - slot_wall, bracket_height - block_radius ]) {
    block();
  }
}

module block() {
  rotate([ 0, 90, 0 ]) {
    cylinder(h = block_width, r1 = block_radius, r2 = block_radius);
  }
}
