
perspex_thickness = 5;

base_depth = 330;
base_width = 50;
base_thickness = 2;

slot_height = 30;
slot_wall = 3;

// How much do we expand slots when we're printing a support inside the slot
support_padding = 0.1;

strengther_radius = 8;
// the ends of the slot are higher than the middle, what is the depth of these
// end pieces
end_depth = 40;
// the slot in the middle section is less high, how high?
centre_slot_height = 5;

shelf_overlap = 10;
// shelf_width is used as a cutout so this is fairly arbitrary
shelf_width = 100;
shelf_depth = 365;

// support_height is used as a cutout so this is fairly arbitrary
support_height = 130;

// calculated measurements

support_slot_depth = base_depth - (slot_wall * 2);

block_width = shelf_overlap / 2;
block_radius = slot_wall / 2;
