# Intuitive Aerospace: notes and models

[![View on File Exchange](https://www.mathworks.com/matlabcentral/images/matlab-file-exchange.svg)](https://www.mathworks.com/matlabcentral/fileexchange/185616-intuitive-aerospace-notes-and-models)

The working behind the Intuitive Aerospace videos: the MATLAB that computes the numbers, and notes on where each number
comes from. Every video has its own folder, and each folder runs on its own.

## Videos

### Europa Clipper, Part 1: could I predict its path from public data?

[![Open in MATLAB Online](https://www.mathworks.com/images/responsive/global/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=ehills02/Intuitive-Aerospace-Notes-and-Models&file=europa-clipper-part-1/europa_clipper_companion.m&project=europa-clipper-part-1/matlab.toml)

On 3 December 2026, NASA's Europa Clipper flew past Earth on its way to Jupiter. Working with AI and only public data,
I built a model in MATLAB to predict that pass.

- **Video:** [Could I Predict a NASA Spacecraft's Path With AI?](https://youtu.be/LOtKbGmnQcY)
- **Code:** [europa-clipper-part-1](europa-clipper-part-1), a Live Script with one section per chapter of the video
- **Notes and sources:** [NOTES.md](europa-clipper-part-1/NOTES.md), every number with its source, and which values are
  my own choices
- **To rerun it:** MATLAB R2026b or later; the chapters that fly Clipper also need the Aerospace Toolbox

## How to use a folder

- **Just reading:** open the folder's `NOTES.md` here on GitHub. The figures are saved inside the Live Script, so you
  can see them in MATLAB without running anything.
- **In your browser:** press the video's **Open in MATLAB Online** button. You need a MathWorks account.
- **On your computer:** choose **Code > Download ZIP** above, or clone the repo. In MATLAB, open the project first
  (double-click `matlab.toml` in the video's folder), then open the Live Script.

## Questions and corrections

If you work in the field and see where a model falls short, please open an issue or comment on the video.

## License and credits

The code is under the [MIT License](LICENSE). Data and imagery belong to the sources credited in each folder's README.

## Disclaimer

I work at MathWorks, which makes MATLAB. This is a personal project: all work here is my own, done independently of
MathWorks, and it does not represent MathWorks' views.

Not affiliated with or endorsed by NASA or JPL.
