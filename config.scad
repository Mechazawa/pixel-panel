// General
countX = 12;
countY = 12;

// Based on the LED strips you want to use
ledSize = 4.85; // The size of the LED itself
ledSpacing = 11.7; // The distance edge-to-edge between LEDs on the strip
ledStripWidth = 10.3;
cellSize = ledSize + ledSpacing;

// Top plate
pixelSpacing = 1.90; 
pixelSize = cellSize - pixelSpacing; 
pixelHeight = 1.00; 
plateHeight = 1.80; 

// Back plate
backPlateHeight = 3.0;
backPlateCutoutWidth = 11.0;
backPlateCutoutDepth = 1.0;
backPlateWiringHole = 3.0;

// Spacer
spacerHeight = 6.0;
spacerWall = 2.0;
spacerKeyHeight = backPlateCutoutDepth - 0.1;
spacerKeyWidth = ledStripWidth - 0.2;

// Electronics compartment
compartmentHeight = 15.0;
compartmentWall = spacerWall;
compartmentBaseHeight = 2.0;
// Open walls get windows, closed walls stay solid. Order: bottom, left, right, top.
compartmentOpenSides = [true, true, true, false];
compartmentRim = 6.0; // Solid border kept around the base cutout and at the window ends
compartmentLip = 2.0; // Wall strip kept above the windows, glued to the back plate
compartmentWindowMaxSpan = 50.0; // Longer walls get extra posts, so the lip bridge stays printable
compartmentPostWidth = 4.0;
compartmentWindowRadius = 3.0; // Must stay below half the window height

// Wall mount: the top part of the base stays solid and holds two keyholes
compartmentSolidFraction = 1 / 3;
keyholeHeadDiameter = 9.0;
keyholeShankDiameter = 4.5;
keyholeSlotLength = 9.0; // Distance the panel drops from the wide hole to the seated position
keyholeInsetFraction = 1 / 4; // Keyhole distance from each side, as a fraction of the panel width
// Seated screw centres, shared with the drill template. The slot points up, so the panel drops onto the screws.
keyholeSeatXs = [countX * cellSize * keyholeInsetFraction, countX * cellSize * (1 - keyholeInsetFraction)];
keyholeSeatFromTop = countY * cellSize * compartmentSolidFraction / 2 - keyholeSlotLength / 2;

// Drill template for the keyholes
templateHeight = 1.2;
templatePilotHole = 2.5;
templateMargin = 15.0;

// Gluing jig
jigClearance = 0.3;
jigWall = 3.0;
jigCornerLength = 30.0;
jigBaseHeight = 2.0;
jigHoleMargin = 15.0;
