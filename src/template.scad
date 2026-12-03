include <../config.scad>;

// Hold the top edge against a level line on the wall and drill through the pilot holes.
// The top edge matches the top edge of the panel, and the notch marks its centre.
module template() {
    totalWidth = countX * cellSize;
    plateDepth = keyholeSeatFromTop + templateMargin;
    notchSize = 4;

    difference() {
        cube([totalWidth, plateDepth, templateHeight]);

        for (x = keyholeSeatXs)
            translate([x, plateDepth - keyholeSeatFromTop, -0.01])
                cylinder(d = templatePilotHole, h = templateHeight + 0.02, $fn = 24);

        translate([totalWidth / 2, plateDepth - notchSize, -0.01])
            linear_extrude(templateHeight + 0.02)
                polygon([[0, 0], [-notchSize, notchSize + 0.01], [notchSize, notchSize + 0.01]]);
    }
}

template();
