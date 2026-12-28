# Leaf Headspace

**Concept (TRL 2)** · Chamber comparison: software checked on synthetic data only ([checks and limits](SOFTWARE-EVIDENCE.md)). No physical build, real data or field trial yet.

A reusable chamber draws air past a gas sensor. The grower or research partner records a blank, a leaf measurement and a recovery check in the same session. The first use is a controlled greenhouse sampling study.

**Can a chamber sensor distinguish a freshly clipped tomato leaflet from a handled, intact one?** [Product page](https://oasisagritech.org/products/leaf-headspace/) · [Study page](https://oasisagritech.org/studies/plant-senses/leaf-headspace/) · [Research programme](https://oasisagritech.org/studies/plant-senses/)

## Current evidence

Research instrument concept with an offline analysis tool tested on synthetic records. Hardware calibration, plant observations and independent field trials are pending. The fixture values demonstrate the calculations.

## Assemble the first bench

Change in gas resistance relative to a matched blank, with relative humidity and air temperature recorded alongside it. Select the components in [parts.csv](parts.csv). Arrange them as described below. Obtain local quotations and agree access to the reference before purchasing components.

Run empty, humidified-empty, sham-handled and clipped-leaf sessions in random order. Use the same chamber volume, flow, heater step and sampling delay. Allow the baseline to stabilise. Record the median blank and sample resistance over fixed 60-second windows and retain the full trace. Alternate vessels and test an empty vessel after a strong sample.

## Run a measurement

Python 3.9 or later, standard library only. From this folder run

```sh
python -m unittest -v
python analyze.py example.csv
python trial.py allocate --blocks 8 --seed 29173
python trial.py summarize synthetic-trial.csv
```

Copy the example header into a fresh CSV. Resistance in ohms from the same heater step and time window. Relative humidity in percent. Record air temperature and collection times in the field log. Each record needs a unique ID. The script rejects missing or invalid measurements and writes the complete result to standard output. Preserve the original CSV and redirect the output to a different file if desired.

## Start a trial

Save the allocation output to a fresh file before applying treatments. Keep its seed with the protocol. Record raw observations in [field-log.csv](field-log.csv). Use the allocation's outcome column for one endpoint per experimental unit. Log blank/sample resistance for each independent plant.

The summary command reports prespecified contrasts of within-block means and percentile intervals from 5,000 whole-block bootstrap samples. It requires the planned allocation in every block. Few blocks give imprecise intervals. Review missing units and report attrition separately before choosing an appropriate missing-data analysis. The synthetic trial exists to exercise this workflow.

## Study and references

[Study protocol](STUDY.md) · [Annotated research basis](RESEARCH.md) · [Bibliography CSV](references.csv)

## Interpretation

A resistance change does not identify a compound, insect or disease. Detection lead time and open-air range remain unmeasured.

## Cite

Haddad H. (2026). Leaf Headspace v0.2.0 [Software]. Oasis Agritech. https://doi.org/10.5281/zenodo.25072108

This DOI always resolves to the latest archived version.

## Use of AI

Much of this repository (code, designs and documentation) was produced with generative AI tools, including Anthropic's Claude, OpenAI Codex and Google Gemini, under the direction of the author. Check anything here before you rely on it. See [AI-USE.md](.github/AI-USE.md) and [how generative AI was used](https://oasisagritech.org/pricing/#ai).

## Licensing

- Software: MIT, see [LICENSE](LICENSE).
- Hardware design (the parts list in [parts.csv](parts.csv)): CERN Open Hardware Licence Version 2, Permissive (CERN-OHL-P-2.0), see [LICENSE-HARDWARE.txt](LICENSE-HARDWARE.txt).
- Documentation and example data (this README, the study, research notes and CSV examples): Creative Commons Attribution 4.0 (CC BY 4.0), see [LICENSE-DOCS.txt](LICENSE-DOCS.txt).

Third-party publications retain their own rights.

The [`LICENSES/`](LICENSES/) folder and [`REUSE.toml`](REUSE.toml) record which licence covers each file, in the machine-readable [REUSE](https://reuse.software/) format. Security problems: see [SECURITY.md](.github/SECURITY.md). Contributions: see [CONTRIBUTING.md](.github/CONTRIBUTING.md).

## 3D-printable parts

OpenSCAD source and STL files are in [`hardware/3d/`](hardware/3d/). [Turn them in 3D](https://oasisagritech.org/designs/leaf-headspace/). CAD only: not yet sliced, printed or fit-checked.

[`okh.toml`](okh.toml) lists where the parts list, build instructions and design files are, in the machine-readable Open Know-How format, so that open hardware search engines and reviewers (for example under DIN SPEC 3105) can find them.
