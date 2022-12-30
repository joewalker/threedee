$fn=50;

// The desk dimensions are fixed
desk_thickness = 18;
desk_depth = 800;
desk_width = 1200;
desk_corner_radius = 80;

// This is the space between the desk surface and the underside of the shelf
// This will allow the phone (just) and the globe to fit underneith
shelf_height = 160;

// The planks from David are 20×144×1400
// Sarah's desk is 1200 long but has corners with an 80 radius so we cut the
// planks down to (1200-(desk_corner_radius×2)=1040) so the shelf doesn't overhang the desk
shelf_width = desk_width - (desk_corner_radius * 2);

// We're using the full depth of both planks
shelf_depth = (144 * 2);

// This is from the thickness of the planks that we got from David
shelf_thickness = 20;

// This is just the thickness of the wood from the kitchen worktops
support_thickness = 40;

// There's a board at the back to help with rigidity but also to prevent stuff
// being pushed back into Joe's desk elevation zone
rear_thickness = 5;

// It will look better if the shelf supports don't go all the way to the front
// of the shelf
front_support_gap = 50;

// The shelf gap is based on the dimensions of the wood we've selected for the
// rear which is 370 × 695 × 5
support_gap = 695 - (support_thickness * 2);

// The subshelf is the smaller shelf that fits underneith the main desk shelf
// The thickness is going to be defined by the wood that we find for the job
// We need something thick enough to be able to support whatever we rest on it
subshelf_thickness = 5;

// How deep a grove to we cut into the supports into which to slide the
// subshelf?
subshelf_grove_depth = 5;

module shelf() {
  color("Tan") {
    plank_size = [ shelf_width, shelf_depth / 2, shelf_thickness ];
    echo("plank_size=", plank_size);

    translate([ -(shelf_width / 2), -(shelf_depth / 2), shelf_height ]) {
      cube(size=plank_size);
    }
    translate([ -(shelf_width / 2), -shelf_depth, shelf_height ]) {
      cube(size=plank_size);
    }
  }
}

module supports() {
  color("SaddleBrown") {
    support_size = [
      support_thickness,
      shelf_depth - rear_thickness - front_support_gap,
      shelf_height
    ];
    echo("support_size=", support_size);

    right_support_translation = [
      (support_gap / 2),
      -shelf_depth + front_support_gap,
      0
    ];
    translate(right_support_translation) {
      cube(size=support_size);
    }

    left_support_translation = [
      -support_thickness - (support_gap / 2),
      -shelf_depth + front_support_gap,
      0
    ];
    translate(left_support_translation) {
      cube(size=support_size);
    }
  }
}

module rear() {
  color("Sienna") {
    rear_size = [
      support_gap + (support_thickness * 2),
      rear_thickness,
      shelf_height
    ];
    echo("rear_size=", rear_size);

    translate([ -(support_gap / 2) - support_thickness, -rear_thickness, 0 ]) {
      cube(size=rear_size);
    }
  }
}

module subshelf() {
  color("Chocolate") {
    subshelf_size = [
      support_gap + (subshelf_grove_depth * 2),
      shelf_depth - rear_thickness - front_support_gap,
      subshelf_thickness
    ];
    echo("subshelf_size=", subshelf_size);

    translate([ -(subshelf_size[0] / 2), -subshelf_size[1] - rear_thickness, shelf_height / 2 ]) {
      cube(size=subshelf_size);
    }
  }
}

module desk_shelf() {
  shelf();
  supports();
  rear();
  subshelf();
}

module desk_surface() {
  color("BurlyWood") {
    translate([ -((desk_width / 2) - desk_corner_radius), -(desk_depth - desk_corner_radius), -desk_thickness ]) {
      minkowski() {
        cube([ desk_width - (desk_corner_radius * 2), desk_depth - (desk_corner_radius * 2), desk_thickness ]);
        cylinder(r=desk_corner_radius, h=1);
      }
    }
  }
}

desk_surface();

desk_shelf();
