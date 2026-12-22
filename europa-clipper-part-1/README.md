# Europa Clipper, Part 1: the MATLAB behind the video

[![Open in MATLAB Online](https://www.mathworks.com/images/responsive/global/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=ehills02/Intuitive-Aerospace-Notes-and-Models&file=europa-clipper-part-1/europa_clipper_companion.m&project=europa-clipper-part-1/matlab.toml)
[![View on File Exchange](https://www.mathworks.com/matlabcentral/images/matlab-file-exchange.svg)](https://www.mathworks.com/matlabcentral/fileexchange/185616-intuitive-aerospace-notes-and-models)

The video: [Could I Predict a NASA Spacecraft's Path With AI?](https://youtu.be/LOtKbGmnQcY)

Every number in the video, with where it comes from and which values are my own choices: [NOTES.md](NOTES.md).

**Open the project first:** double-click `matlab.toml` in this folder, or run `openProject("<this folder>")`.
It puts `src`, `plots`, `data` and `results` on the path. Then open `europa_clipper_companion.m`. Rerunning needs
MATLAB R2026b or later. On an older release, run `addpath src plots data results` in this folder instead of opening
the project.

**In MATLAB Online:** the button above copies the repo to your MATLAB Drive and opens the project and the script. If a
function isn't found, the project didn't open: double-click `matlab.toml` in `europa-clipper-part-1`.

Every figure is already drawn in the Live Script, so you can read it without running anything. Press **Run** to
redraw them; the whole script runs in about half a minute.

Each section is one chapter of the video, in its order and with its name: the picture from the video, what it said,
what the code computes from which data, the equations it uses, then the code that computes the chapter's number and
draws it. Every
chapter loads its own data, so Run Section works on any one of them.

**How the flights work:** every run is an N-body numerical propagation with `propagateOrbit` (Aerospace Toolbox):
Clipper flown through the pull of the Sun, Mercury to Neptune and the Moon as point masses (positions from DE430),
with sunlight pushing on a 135 m² area that always faces the Sun. Inside Mars's or Earth's sphere of influence the
centre switches to that planet and its gravity field replaces its point mass (GMM-2B, EGM2008, degree 20). The
chapter "Testing it at Mars" writes one flight out call by call, with its equations; the others use
`src/clipFlight.m`, which does the same.

**Toolboxes, only to rerun:** the chapters that fly Clipper (Building the model, Testing it at Mars, My first
prediction, Adding the wing turn, and The Earth test with its recompute switch on) need the Aerospace Toolbox.
Everything else needs MATLAB alone.

**What is precomputed:** three studies (the force ranking, the 1 km nudge carried to Earth, the long prediction from
after Mars) are loaded from `results/`. Each sits behind a `recompute = false;` line in its chapter; set it to
`true` to rerun it from the shipped data.

**Where the numbers come from:** every CSV in `data/` starts with comment lines naming JPL's file and the epoch it
was read at (JPL Horizons and NAIF navigation files). The kind of each constant (sourced, derived, measured, mine)
is in `data/constants.csv`. Nothing here needs JPL's kernels or a download.

JPL's reconstruction of the 3 December flyby is not published yet, so the Earth chapters compare with JPL's
late-September prediction.

| Folder | What's in it |
|---|---|
| `src/` | the functions the chapters call: the flight (`clipFlight`, `clipModel`), patched conics, B-plane, plate model, `clipRead` for the CSVs |
| `plots/` | one function per figure, named for what it draws |
| `data/` | JPL states, trajectory extracts, planned burns, planet tables, constants |
| `results/` | the precomputed studies |

## Credits

- **Data:** NASA/JPL Horizons, NASA/JPL NAIF navigation files, DE440s.
- **Imagery in the stills:** NASA Blue Marble; USGS Astrogeology Europa mosaic (Voyager-Galileo SSI); Yale Bright Star
  Catalogue; USGS Astrogeology Mars (Viking); NASA/JPL/Space Science Institute (Jupiter); NASA/Goddard SVS Milky Way with Gaia DR2 (ESA/Gaia/DPAC); NASA Europa Clipper scale model 2025D
  (D. Doody, CC0); FIBA Official Basketball Rules (court size).
- **Papers:** as cited in the Sources chapter of the script.

## Disclaimer

I work at MathWorks, which makes MATLAB. This is a personal project: all work here is my own, done independently of
MathWorks, and it does not represent MathWorks' views.

Not affiliated with or endorsed by NASA or JPL.

## License

The code is under the MIT License (`LICENSE`). The data comes from NASA/JPL, and the imagery in the stills belongs to
the sources credited above.
