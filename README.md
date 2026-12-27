# MK127 EAF mods

3D-printable parts for motorising the coarse focus knob of an MK127 telescope
with an electronic focuser (EAF) that has a 5 mm shaft: a GT2 belt drive, and a mount for the Gemini EAF.

![Focus knob jacket and three pulleys](images/mk127_eaf_gt2_pulleys.png)

**Status:** the pulleys have been checked in CAD but not yet print-tested. Print one and check the
fit before relying on it.

## Files

Each part comes as OpenSCAD (`.scad`), SolidCraft (`.sc`) and ready-to-slice `.stl`.

| Part | Teeth | Ratio | Files |
|---|---|---|---|
| Focus knob jacket | 52 | - | [`jacket/`](jacket) |
| Pulley, most belt grip | 52 | 1:1 | `pulleys/eaf_gt2_52T_5mm_ratio_1to1` |
| Pulley, middle option | 35 | 1.49:1 | `pulleys/eaf_gt2_35T_5mm_ratio_1.5to1` |
| Pulley, most torque and finest steps | 26 | 2:1 | `pulleys/eaf_gt2_26T_5mm_ratio_2to1` |

The jacket slides over a 17-tooth XL gear profile (24.2 mm root diameter) and gives it 52 GT2 teeth.
Measure your knob first. You need the jacket and one pulley.

The Gemini EAF mount is in [`mount/`](mount) and is described [below](#gemini-eaf-mount).

## Hardware for each pulley

- 1 x M3 heat-set insert, 4 mm long x 5 mm outside diameter
- 1 x M3 x 6 mm grub screw
- GT2 (2 mm pitch) closed belt, 6 mm wide

Approximate shaft-to-knob centre distance with a 200 mm belt:

| Pulley | Distance |
|---|---|
| 52T | 48.0 mm |
| 35T | 56.2 mm |
| 26T | 60.4 mm |

Slot the motor mount so you can set the belt tension.

## Gemini EAF mount

![Gemini EAF mount with its insert positions](images/mk127_af_mount.png)

`mount/mk127_af_mount` holds a Gemini EAF on the back of the MK127 **without using either of the scope's two
dovetail mounts**. That leaves both free for a guide scope, power box or controller.

The mount hooks over the rear edge of the scope and loops around the visual back and focus knob. The EAF's
aluminium L bracket bolts to the flat plate, and a tension screw at the opposite end secures the mount to the scope.

| Hole | Quantity | Hole diameter | Wall thickness | Heat-set insert | Purpose |
|---|---|---|---|---|---|
| Flat plate | 2, spaced 10 mm apart | 5.8 mm | about 3.3 mm | M5 | Holds the Gemini EAF L bracket |
| Round end | 1 | 6.8 mm | 5 mm | M6 | Tension screw that secures the mount |

- **Check your inserts before printing.** Outside diameters vary by brand, so compare yours with the hole diameters
  above and change the `d=5.8` and `d=6.8` values in the `.scad` file if needed.
- **Check the insert length too.** An insert longer than the wall is thick will stick out. On the flat plate it must not
  press against the scope body.
- The model is sized for a 153.5 mm rear body and a 59 mm visual back. Measure your scope first.
- The holes are not slotted, so any belt tension adjustment has to come from the L bracket.
- The two rounded outer shapes in the `.sc` file are flat-faced, because OpenSCAD's `hull()` has no exact SolidCraft equivalent.

## Printing the belt drive parts

- Print the pulleys **top face down**, with the base cylinder pointing up. They are designed to need no supports.
- Use at least 4 walls, so the insert melts into solid plastic.
- Test your insert in a small block with a 4.5 mm hole first. Change `insert_d` if it is loose or tight.
- Print a short jacket (`height` of about 5 mm) first to check the fit on the knob and in the belt.

## Things to know

- **Check your motor shaft.** These pulleys are for a 5 mm shaft. Some newer focusers use 4 mm: change `shaft_d`.
- **Jacket fit:** the SolidCraft version has a `fit_clearance` setting, 0 mm by default. Try 0.2 mm if it is too tight.
- **Jacket grooves:** they are simple straight-sided teeth. If the belt rides high, reduce the tooth base width
  (`gt2_base_width` in OpenSCAD, `gt2_base_w` in SolidCraft) from 1.2 to about 0.9 mm.
- Reset the focuser's travel limit and backlash after changing pulleys.

## Licence

[MIT](LICENSE)
