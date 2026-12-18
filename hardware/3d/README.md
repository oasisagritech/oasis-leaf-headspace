# Leaf Headspace: 3D-printable parts

Chamber lid with air ports and BME688 pocket. Fits inside an 86 mm jar mouth with a silicone ring. PLA and PETG give off volatiles: line air-facing surfaces with PTFE tape and run blank cycles, or machine this part in PTFE.

**Status:** CAD available: drafted in OpenSCAD and rendered to STL. Not sliced, printed or fit-checked.

Source: `leaf-headspace.scad` (OpenSCAD 2021.01 or later). Board and sensor sizes are nominal: measure yours and edit the source before printing.

| File | Size X × Y × Z (mm) | Solid volume, before (cm³) | Revision 3 (cm³) | Saved |
|---|---|---|---|---|
| `stl/chamber-lid.stl` | 96 × 96 × 26.9 | 61.2 | 43.6 | 29% |
| `stl/leaf-stand.stl` | 50 × 50 × 23.9 | 7.0 | 5.7 | 20% |
| **All** | | 68.2 | 49.2 | 28% |

**Revision 3 (2026-12-18):** The outer face of the chamber lid has pockets between six spokes and the barb and lead bosses; 2.4 mm stays under every air-facing surface, so the headspace volume is unchanged. The leaf stand has a 2.4 mm web, a stiff rim and a tapered stem. Hole sizes and positions, seats, fits and overall sizes are unchanged; checked with `parts_check.json` (OasisAgritech parts checker). Solid volume is the plastic in a fully solid part; real prints use less with infill.

3D view: https://oasisagritech.org/designs/leaf-headspace/

Licence: CERN-OHL-P-2.0 (hardware).
