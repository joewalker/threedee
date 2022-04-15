
include <variables.scad>;

bracket();

// How much of the vertical perspex is inside the grip?
grip_slot_height = 10;

// how much material do we have outside the minimum for a slot + slot walls
grip_width_extra = 10;

// Add 0.1 to the perspex_thickness to allow smooth entry/exit but still grip
// And then add another 0.1 to because we're printing a support in the slot
slot_width = perspex_thickness + 0.2;

module bracket() {
  bracket_width = slot_width + (slot_wall * 2) + grip_width_extra;
  bracket_height = grip_slot_height + slot_wall + (perspex_thickness * 2);
  bracket_depth = shelf_depth + (slot_wall * 2);

  /*difference()*/ {
    // main section from which we cut holes
    translate([ -(bracket_width / 2), 0, 0 ]) {
      cube([ bracket_width, bracket_depth, bracket_height ]);
    }

    // slot for the vertical perspex
    support_slot_offset = -support_height + slot_wall;
    translate([ -(slot_width / 2), slot_wall, support_slot_offset ]) {
      %cube([ slot_width, support_slot_depth, support_height ]);
    }

    // left hand shelf
    lh_shelf_z = grip_slot_height + slot_wall;
    lh_self_x = -shelf_width + (shelf_overlap / 2);
    translate([ lh_self_x, slot_wall, lh_shelf_z ]) {
      // cube z should be slot_width but we don't want a bridge
      %cube([ shelf_width, shelf_depth, perspex_thickness ]);
    }

    // right hand shelf
    translate([ - (shelf_overlap / 2), slot_wall, slot_wall * 3 ]) {
      %cube([ shelf_width, shelf_depth, perspex_thickness ]);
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
