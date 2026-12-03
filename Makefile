BUILD_DIR := build
OVERRIDES :=

# Find OpenSCAD: check PATH first, then macOS app bundle locations
OPENSCAD := $(shell which openscad 2>/dev/null)
ifeq ($(OPENSCAD),)
  OPENSCAD := $(firstword $(wildcard $(HOME)/Applications/OpenSCAD*.app/Contents/MacOS/OpenSCAD))
endif
ifeq ($(OPENSCAD),)
  OPENSCAD := $(firstword $(wildcard /Applications/OpenSCAD*.app/Contents/MacOS/OpenSCAD))
endif
ifeq ($(OPENSCAD),)
  $(error OpenSCAD not found. Install it or add it to your PATH)
endif

SCAD_SOURCES := $(wildcard src/*.scad)

# Every variant with no closed wall, one closed wall, or two closed walls
COMPARTMENT_VARIANTS := open \
	closed_top closed_bottom closed_left closed_right \
	closed_top_bottom closed_left_right \
	closed_top_left closed_top_right closed_bottom_left closed_bottom_right

TARGETS := \
	$(BUILD_DIR)/top_plate_padding.stl \
	$(BUILD_DIR)/top_plate_pixels.stl \
	$(BUILD_DIR)/spacer.stl \
	$(BUILD_DIR)/back_plate.stl \
	$(foreach v,$(COMPARTMENT_VARIANTS),$(BUILD_DIR)/compartment_$(v).stl) \
	$(BUILD_DIR)/template.stl \
	$(BUILD_DIR)/jig.stl

all: $(TARGETS)

COMPARTMENT_RENDERS := $(foreach v,$(COMPARTMENT_VARIANTS),$(BUILD_DIR)/compartment_$(v).png)

render: $(BUILD_DIR)/render.png $(COMPARTMENT_RENDERS)

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BUILD_DIR)/top_plate_padding.stl: src/top_plate.scad config.scad | $(BUILD_DIR)
	"$(OPENSCAD)" -o $@ $(OVERRIDES) -D 'part="padding"' $<

$(BUILD_DIR)/top_plate_pixels.stl: src/top_plate.scad config.scad | $(BUILD_DIR)
	"$(OPENSCAD)" -o $@ $(OVERRIDES) -D 'part="pixels"' $<

$(BUILD_DIR)/spacer.stl: src/spacer.scad config.scad | $(BUILD_DIR)
	"$(OPENSCAD)" -o $@ $(OVERRIDES) $<

$(BUILD_DIR)/back_plate.stl: src/back_plate.scad config.scad | $(BUILD_DIR)
	"$(OPENSCAD)" -o $@ $(OVERRIDES) $<

comma := ,
space := $(subst ,, )
# Turns a variant name such as closed_top_left into compartmentOpenSides (order: bottom, left, right, top)
compartment_sides = [$(subst $(space),$(comma),$(foreach side,bottom left right top,$(if $(filter $(side),$(subst _, ,$1)),false,true)))]

$(BUILD_DIR)/compartment_%.stl: src/compartment.scad config.scad | $(BUILD_DIR)
	"$(OPENSCAD)" -o $@ $(OVERRIDES) -D 'compartmentOpenSides=$(call compartment_sides,$*)' $<

# Seen from the back, with the wall mount strip at the front
$(BUILD_DIR)/compartment_%.png: src/compartment.scad config.scad | $(BUILD_DIR)
	"$(OPENSCAD)" -o $@ $(OVERRIDES) -D 'compartmentOpenSides=$(call compartment_sides,$*)' --imgsize=900,800 --colorscheme=Tomorrow --autocenter --viewall --camera=0,0,0,235,0,25,0 $<
	magick $@ -transparent "#F8F8F8" $@

$(BUILD_DIR)/template.stl: src/template.scad config.scad | $(BUILD_DIR)
	"$(OPENSCAD)" -o $@ $(OVERRIDES) $<

$(BUILD_DIR)/jig.stl: src/jig.scad config.scad | $(BUILD_DIR)
	"$(OPENSCAD)" -o $@ $(OVERRIDES) $<

$(BUILD_DIR)/render.png: src/render.scad $(SCAD_SOURCES) config.scad | $(BUILD_DIR)
	"$(OPENSCAD)" -o $@ $(OVERRIDES) --imgsize=1920,1080 --colorscheme=Tomorrow $<
	magick $@ -transparent "#F8F8F8" $@

clean:
	rm -rf $(BUILD_DIR)

.PHONY: all clean render
