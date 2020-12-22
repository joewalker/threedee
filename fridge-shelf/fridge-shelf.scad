
/*
       top_width
      <---------->

      +----------+                             ↑
      |          |      ↑      top_stop_height |  ↑
      |          |      ↓ top_height           |  |
      +---+  +---+                             ↓  |
          |  |               ↑                    |
          |  |               | leg_height         | total_height
          |  |               | (calculated)       |
          |  |               ↓                    |
+---------+  +---------+       ↑                  |
|                      |       | base_height      |
+----------------------+       ↓                  ↓

         -→  ←- leg_width

←----- base_width -----→
*/

total_height = 150;
shelf_depth = 330;

base_height = 5;
base_width = 60;

top_width = 40;
top_height = 5;
top_stop_height = 10;
top_stop_depth = 5;

leg_width = 10;
leg_height = total_height - top_height - base_height;

support_gap = 5; // how far between supports

module center_support() {
  translate([ -base_width / 2, 0, 0 ]) {
    cube([ base_width, shelf_depth, base_height ]);
  }

  translate([ -leg_width / 2, 0, base_height ]) {
    cube([ leg_width, shelf_depth, leg_height ]);
  }

  translate([ -top_width / 2, 0, base_height + leg_height ]) {
    cube([ top_width, shelf_depth, top_height ]);
  }

  translate([ -top_width / 2, 0, base_height + leg_height + ((top_stop_height - base_height) / 2) ]) {
    difference() {
      rotate(90, [0, 1, 0]) {
        cylinder(h=top_width, r1=top_stop_height/2, r2=top_stop_height/2);
      }
      translate([0, -top_stop_depth, -top_stop_depth]) {
        cube([ top_width, top_stop_depth, top_stop_height ]);
      }
    }
  }

  height = base_height + leg_height + top_stop_height;
  translate([ -top_width / 2, shelf_depth - top_stop_depth, 0 ]) {
    cube([ top_width, top_stop_depth, height ]);
  }
}

// center_support();

// translate([ base_width + support_gap, 0, 0 ]) {
//   difference() {
//     center_support();
//     cube([ base_width, shelf_depth, total_height + 10 ]);
//   }
// }

translate([ - base_width - support_gap, 0, 0 ]) {
  difference() {
    center_support();
    translate([ - base_width, 0, 0 ]) {
      cube([ base_width, shelf_depth, total_height + 10 ]);
    }
  }
}
