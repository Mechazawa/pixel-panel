include <../config.scad>;

module compartment() {
    totalWidth = countX * cellSize;
    totalDepth = countY * cellSize;

    difference() {
        cube([totalWidth, totalDepth, compartmentHeight]);

        // Inner cavity (open top)
        translate([compartmentWall, compartmentWall, compartmentBaseHeight])
            cube([totalWidth - 2 * compartmentWall,
                  totalDepth - 2 * compartmentWall,
                  compartmentHeight - compartmentBaseHeight + 0.01]);

        // Base cutout below the solid wall mount strip
        translate([compartmentRim, compartmentRim, -0.01])
            cube([totalWidth - 2 * compartmentRim,
                  totalDepth * (1 - compartmentSolidFraction) - compartmentRim,
                  compartmentBaseHeight + 0.02]);

        for (x = keyholeSeatXs)
            translate([x, totalDepth - keyholeSeatFromTop, -0.01])
                _keyhole(compartmentBaseHeight + 0.02);

        for (side = [0:3])
            if (compartmentOpenSides[side])
                _wall_windows(side);
    }
}

module _keyhole(height) {
    hull() {
        translate([0, -keyholeSlotLength, 0])
            cylinder(d = keyholeShankDiameter, h = height, $fn = 32);
        cylinder(d = keyholeShankDiameter, h = height, $fn = 32);
    }

    translate([0, -keyholeSlotLength, 0])
        cylinder(d = keyholeHeadDiameter, h = height, $fn = 48);
}

module _wall_windows(side) {
    run = _side_length(side) - 2 * compartmentRim;
    count = ceil((run + compartmentPostWidth) / (compartmentWindowMaxSpan + compartmentPostWidth));
    width = (run - (count - 1) * compartmentPostWidth) / count;

    for (i = [0:count - 1])
        _wall_cut(side,
                  compartmentRim + i * (width + compartmentPostWidth),
                  width,
                  compartmentBaseHeight,
                  compartmentHeight - compartmentBaseHeight - compartmentLip);
}

function _side_length(side) = side == 0 || side == 3 ? countX * cellSize : countY * cellSize;

// Sides follow compartmentOpenSides: 0 = bottom (Y=0), 1 = left (X=0), 2 = right (X=max), 3 = top (Y=max).
// Rounded corners give the posts a fillet where they join the lip and the rim.
module _wall_cut(side, offset, width, z, height) {
    totalWidth = countX * cellSize;
    totalDepth = countY * cellSize;
    origins = [
        [offset, -0.01, z],
        [-0.01, offset, z],
        [totalWidth - compartmentWall - 0.01, offset, z],
        [offset, totalDepth - compartmentWall - 0.01, z],
    ];
    thickness = compartmentWall + 0.02;

    if (side == 0 || side == 3)
        translate(origins[side] + [0, thickness, 0])
            rotate([90, 0, 0])
                _rounded_window(width, height, thickness);
    else
        translate(origins[side])
            rotate([90, 0, 90])
                _rounded_window(width, height, thickness);
}

module _rounded_window(width, height, thickness) {
    linear_extrude(thickness)
        offset(r = compartmentWindowRadius, $fn = 32)
            offset(delta = -compartmentWindowRadius)
                square([width, height]);
}

compartment();
