# Leaf Headspace · software checks

15 December 2026 · Stage: Concept (TRL 2). These are software checks on synthetic data, not a hardware or field result.

**Tested function** — Chamber comparison. All inputs are synthetic.

## Result

9 automated tests passed. The example gave a log ratio of 0.22314 with a one-point humidity difference. The browser calculation and Python agreed on 300 generated inputs. Allocation and the separate blocked trial summary ran from the command line.

## Repeat the run

Run from this project directory using Python 3.13 and pytest. Use NumPy for sensor models and signal simulations, Pillow for AquaGreen, Node.js for browser parity and Drumline, and a C++17 compiler for firmware replay. The combined package includes the tested versions.

```
python -m pytest -q
python analyze.py example.csv
python trial.py allocate --seed 2026
python trial.py summarize synthetic-trial.csv
```

## Evidence still needed

Test blank chambers, humidity effects and repeatability.

Base revision before this release: [91f103fcc1](https://github.com/oasisagritech/oasis-leaf-headspace/commit/91f103fcc19d3c79f00a6d8ea3920bd2ca4844a9). See [test log](software-evidence/run.txt).
