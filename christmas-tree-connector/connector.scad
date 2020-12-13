
stick_length = 35;
stick_width_top = 12;
stick_width_base = 10;

cup_height = 11;
cup_diameter_top = 15;
cup_diameter_base = 14;
cup_thickness = 3;

spike_depth = 30;
spike_diameter = 6.1;

color("grey") {
  difference() {
    union() {
      inverted_truncated_pyramid(
        height = stick_length,
        width_base = stick_width_base,
        width_top = stick_width_top
      );
      joiner();
      cup();
    }
    translate([0, 0, cup_height - spike_depth]) {
      cylinder(h=spike_depth, r1=spike_diameter/2, r2=spike_diameter/2);
    }
  }
}

/**
 * There are 2 cutouts, this is only the larger
 */
module cup() {
  outer_radius_top = (cup_diameter_top + (cup_thickness * 2)) / 2;
  inner_radius_top = cup_diameter_top / 2;
  outer_radius_base = (cup_diameter_base + (cup_thickness * 2)) / 2;
  inner_radius_base = cup_diameter_base / 2;

  difference() {
    cylinder(h=cup_height, r1=outer_radius_base, r2=outer_radius_top);

    translate([0, 0, cup_thickness]) {
      cylinder(
        h=cup_height - cup_thickness,
        r1=inner_radius_base,
        r2=inner_radius_top
      );
    }
  }
}

/**
 * This wasn't part of the original piece
 */
module joiner() {
  outer_radius_base = (cup_diameter_base + (cup_thickness * 2)) / 2;
  translate([0, 0, -outer_radius_base]) {
    cylinder(h=outer_radius_base, r1=0, r2=outer_radius_base);
  }
}

/**
 * The stick goes from the cup downwards
 * It is wider at the top than the bottom. We build the full thing and trim.
 */
module inverted_truncated_pyramid(height, width_base, width_top) {
  cutaway = abs(width_top - width_base) / 2;
  echo("cutaway=", cutaway);
  angle = atan(cutaway / height);
  echo("angle=", angle);

  translate([-width_top / 2, -width_top / 2, 0]) {
    difference() {
      translate([0, 0, -height]) {
        cube([width_top, width_top, height]);
      }

      translate([0, width_top, 0]) {
        rotate(-angle, [1, 0, 0]) {
          translate([0, 0, -height - cutaway]) {
            cube([width_top, cutaway, height + cutaway]);
          }
        }
      }

      translate([width_top, 0, 0]) {
        rotate(angle, [0, 1, 0]) {
          translate([0, 0, -height - cutaway]) {
            cube([cutaway, width_top, height + cutaway]);
          }
        }
      }

      rotate(angle, [1, 0, 0]) {
        translate([0, -cutaway, -height - cutaway]) {
          cube([width_top, cutaway, height + cutaway]);
        }
      }

      rotate(-angle, [0, 1, 0]) {
        translate([-cutaway, 0, -height - cutaway]) {
          cube([cutaway, width_top, height + cutaway]);
        }
      }
    }
  }
}
