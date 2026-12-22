# Notes and sources

*Europa Clipper, Part 1: could I predict Clipper's path from public data? · IntuitiveAero*

This is the detail behind the video: where each number comes from, what I assumed, and what the model leaves out.
It follows the video chapter by chapter. The bold lines are what the video says.

Each number carries one of four labels:

- **Published**: a source states it. The source is in the reference list at the end.
- **Calculated**: arithmetic on published numbers, or on numbers I read from JPL's files. The step is given.
- **My choice**: a value I picked to make the model concrete. Where changing it would change a result, I say so.
- **Measured**: computed by my MATLAB model. A number my code read out of one of JPL's trajectory files is marked
  "Measured (my reading of JPL's file)". JPL does not state those numbers itself.

## The model in brief

JPL navigates Europa Clipper. Every few weeks it fits Clipper's path to the latest tracking and posts the result
as public files [1, 2]. JPL numbers each of these navigation solutions, and the number appears in the file names:
OD094 is solution 94. I use those numbers below to say which file a value came from.

My model starts from Clipper's position and velocity in one of JPL's files and steps it forward in time. It is
built in MATLAB with the Aerospace Toolbox [10]. The forces are the Sun, the planets from Mercury to Neptune and the
Moon, with their positions from the toolbox's planet table. Near Mars or Earth the model switches to that planet's
centre and uses its detailed gravity field. Sunlight pushes on a flat area always facing the Sun. JPL's planned
burns are added as instant changes in speed, each read from JPL's files. JPL's files were read with NASA's SPICE
toolkit [2].

Every comparison with JPL is a check of my model. JPL's numbers are the reference.

---

## 0:00 Could I predict Clipper's path?

**Working with AI, could I predict Clipper's path from public data?**
The path in the opening is from JPL Horizons [1]. It is Clipper's tracked path up to 22 September 2026 and JPL's
prediction after that, drawn faded. Jupiter's system is JPL's reference tour, also from Horizons. The planets are
drawn far larger than to scale while the view is out at the planets' distances. Europa's globe is turned to show
its best-imaged side, so its orientation is a picture choice.

**My test is predicting Clipper's pass by Earth.**
- JPL's predicted pass is 3,227 km above Earth's surface. Measured (my reading of JPL's file): the height at
  closest approach in JPL's late-September prediction (OD092), above the WGS84 shape of the Earth [9], at the
  point under the pass about 2° south of the equator.
- JPL's design value for the flyby height is 3,228 km. Published [3].

## 0:52 Why Europa

**Europa probably has an ocean under its ice, and Clipper will check whether it could support life.**
Published [6]. NASA says the ocean is "thought to be" 60 to 150 km deep, and that the best evidence for it came
from NASA's Galileo spacecraft. Clipper is not a life-detection mission: it looks for the ingredients life would
need. The ice shell is drawn without a thickness because published estimates vary.

**Clipper is the largest spacecraft NASA has developed for a planetary mission.**
- Published [6]: the craft spans 30.5 m from wingtip to wingtip, and each wing is 14.2 m by 4.1 m.
- NASA compares the span to "about the length of a basketball court" [6]. NASA does not say which court, so I
  used the international one: 28 m by 15 m. Published [8]; using that court is my choice.
- The spacecraft on screen is NASA's 3D-print model scaled to the 30.5 m span. The print is only roughly to scale.

**Jupiter's radiation could end a Europa orbiter in months, so Clipper flies past Europa 49 times.**
Published. NASA says a spacecraft orbiting Europa "might only be able to survive for months", while one orbiting
Jupiter should last years [6]. The 49 Europa flybys are from JPL Horizons [1]. The path shown is JPL's planned
tour, and the radiation glow is drawn for illustration.

## 1:57 Getting to Jupiter

**Clipper needed flybys of Mars and then Earth to reach Jupiter.**
- Launch on 14 October 2024 and arrival at Jupiter on 11 April 2030 are published by JPL Horizons [1]. The Mars
  flyby on 1 March 2025 and the Earth flyby on 3 December 2026 are Measured (my reading of JPL's file): the
  closest points in Horizons' trajectory.
- Clipper's launch energy, written C3, was 40.65 km²/s². Published [3].
- Going straight to Jupiter with the least energy takes a C3 of about 77 km²/s², or 75 to 80 depending on where
  Jupiter is in its orbit. Calculated, with both planets on circular orbits. So the launch gave about half of
  what a direct trip needs.
- NASA says that without the Mars and Earth assists, Clipper would need more propellant or a much longer trip [5].

## 2:20 How a flyby changes Clipper's speed

**Mars bent Clipper's path, and that slowed it down around the Sun.**
- Relative to Mars, Clipper came in and left at 10.2 km/s. Measured (my reading of JPL's file): its speed just
  outside Mars's neighbourhood on each side, with Mars's remaining pull taken off.
- Mars was moving around the Sun at 22.1 km/s. Measured (my reading of JPL's file).
- Adding Mars's velocity to Clipper's gives Clipper's speed around the Sun: 24.3 km/s before the flyby and 22.7
  after, about 1.6 km/s slower (1.57). Calculated, by the standard patched-conic method on JPL's trajectory.
- Mars's neighbourhood is its sphere of influence, about 627,000 km from Mars (Calculated, with Laplace's
  formula). Inside it, Clipper's motion is best described from Mars.
- A direct difference of Clipper's speed at entry and exit gives 1.69 km/s slower. It is larger because it also
  includes the Sun's pull during the crossing, which takes about 1.4 days.
- The arrows are drawn in the flyby plane. About 35% of Mars's velocity is out of that plane. That part is the
  same before and after, so it is not drawn.

**Slowing down brought Clipper back to Earth nearly twice as fast relative to Earth.**
- From JPL's numbers: Clipper left Earth at 6.38 km/s relative to Earth. Calculated: the square root of the published
  C3 of 40.65 [3]. JPL's design speed for the Earth flyby is 11.56 km/s. Published [3].
- 11.56 ÷ 6.38 = 1.8: "nearly twice". Calculated.
- The arrows are drawn from my own reconstruction where Clipper's path meets Earth's orbit: 6.41 and 11.57 km/s.
  Calculated, from the shape of Clipper's orbit around the Sun on JPL's path. They are drawn in Earth's orbit
  plane. The parts out of that plane, 1.27 and 1.2 km/s, are not drawn.
- Slowing down at Mars pulled Clipper's orbit in: its farthest distance from the Sun went from about 2.7 AU to
  2.36 AU, and its closest from 0.99 AU to 0.84 AU. Measured (my reading of JPL's file).
- JPL's mission designers say the Mars flyby is used "to leverage the v-infinity relative to the Earth", so that
  the Earth flyby can send Clipper to Jupiter. Published [4].

**On JPL's path, Earth's flyby adds about 3.8 km/s, by my calculation.**
- 3.76 km/s. Calculated, by the same patched-conic method, on JPL's predicted path. That path's pass is within
  3 km of JPL's first fit made with tracking after the flyby.
- A direct difference of the speeds at entry and exit of Earth's neighbourhood gives 3.53 km/s, which includes
  the Sun's pull during the crossing.
- The flyby stretches the orbit's farthest distance from the Sun from 2.36 AU to 5.53 AU. Measured (my reading of
  JPL's planned trajectory to Jupiter). Jupiter is about 5.4 AU from the Sun when Clipper arrives in April 2030
  (Measured, my reading of Horizons [1]). Jupiter's orbit is not a circle, so this differs from its average distance.
- The out-of-plane parts of the Earth flyby speeds, 1.2 and 1.97 km/s, are not drawn.

## 3:15 Building the model

**Aiming 1 km off at Mars puts Clipper about 980 km off a month later.**
- Measured. I ran my model twice from JPL's state three days before Mars (my choice): once as it is, and once
  moved 1 km sideways across the incoming path. Both runs have the same forces and burns, and nothing is re-aimed.
- The two runs are 33 km apart one day after the flyby, and about 980 km apart after 30 days.
- At Earth, 21 months later, the 1 km moves the aim point by 46,000 to 72,000 km, depending on the direction of the
  1 km. Measured. That is 7 to 11 times Earth's radius. Calculated.
- For scale: a nudge of 1 cm/s three days out moves the aim point at Mars by 2.6 km. Measured.

**JPL re-fits Clipper's path every few weeks and posts the files.**
- JPL posted 49 navigation solutions between launch and the Earth flyby, from 22 October 2024 to 1 December 2026.
  Measured: I counted them in the public file directory [2], read on 13 December 2026. The numbering skips, so
  not every solution JPL computes is posted.
- The median gap between postings is 17 days. Calculated.
- My Mars run starts from solution OD042. My Earth run starts from OD094, posted on 15 October 2026.
- My model: the MATLAB Aerospace Toolbox propagator [10], with the Sun, the planets and the Moon as point masses
  from the toolbox's DE430 planet table, the flyby planet's gravity field near a flyby, and sunlight's push with
  Earth's shadow.

**After the Sun, Jupiter's gravity and sunlight move Clipper the most.**
- Measured. I ran my model from JPL's state over 87 days with no burns, 28 April to 24 July 2025 (my choice: the
  longest quiet stretch), then again with one force left out each time. The bars show how far off the path ends.
- Jupiter 2,770 km, sunlight 762 km, Venus 601 km, Earth 434 km, Mars 224 km, Saturn 174 km, Mercury 50 km, the
  Moon 5.3 km, Uranus 2.2 km, Neptune 1.2 km.
- The Sun's own gravity is never left out: it holds Clipper in its orbit. Near a planet the order changes.
- Clipper was 1.97 to 2.26 AU from the Sun over this stretch, where sunlight is 0.2 to 0.26 times as strong as at
  Earth's distance. Calculated: sunlight weakens with the square of the distance. Sunlight's strength is from JPL
  Horizons' body data [1].

## 4:30 Testing it at Mars

**My Mars run landed as close to where Clipper flew as JPL's own estimate.**
- The start: JPL's state of 15 February 2025 from solution OD042, JPL's last estimate before the flyby. JPL fitted
  it with tracking up to 25 February 2025, four days before closest approach on 1 March. From there my model was on
  its own and was never restarted.
- The start date is my choice: the day after the last burn before Mars, so no burn falls between the start and closest approach.
- Sunlight's push in the run is the median of my 9 fits to JPL's tracked path from before the start (the push
  factor is explained in the next chapter).
- My run passed 0.29 km from where Clipper flew. Measured, against JPL's final reconstruction of the flyby. Scored
  the same way, JPL's own OD042 estimate is about 0.27 km off. Measured (my reading of JPL's file).
- Other reasonable push factors (the middle half of my fits) and a later start give 0.26 to 0.44 km.
- On screen the two paths are one line at this scale.

## 4:58 The Earth test

**Predicted from six weeks after Mars, my path was thousands of km off by Earth.**
- The run starts at the end of JPL's first fit after its March 2025 course correction (OD055, posted 16 April 2025). It includes the three
  burns JPL planned for the stretch, each read from JPL's pair of files with and without the burn. Sunlight's push
  is held steady at the median of my fits from before the start (my choice).
- Its daily distance from JPL's path: 128 km at the July 2025 burn, about 2,500 km at the August 2026 burn, and
  about 7,900 km on 1 December 2026. Measured. JPL's path here is its tracked solutions up to 1 October 2026 and its
  prediction after that.
- At the flyby itself, this run passes 7,812 km higher than JPL's first fit after the flyby. Measured.
- My fits to JPL's tracked path find 8 small steps in Clipper's speed, 3 to 30 mm/s each, that were not in the plan
  files I had. Added to the run one at a time, they move its flyby about 6,000 km in all, most of the 7,812 km.
  Measured. That they were small thruster firings is my reasoning.
- The wing turn described later moves this run's flyby another 2,070 km. Measured. Moves measured one at a time
  don't add exactly.
- With the burns and speed steps as flown (hindsight: fitted from later tracking), the flyby still lands about
  1,550 km above JPL's first fit after the flyby with sunlight held steady, and about 480 km below it with the wing
  turn. Measured.

**Navigators expect predictions to drift, and plan corrections for it.**
A drawing of the idea. The widths, distances and drift are not to scale.

**For Earth, I started from a recent fit, the way navigators do.**
- The start: the last state of JPL's solution OD094, on 30 September 2026. JPL posted it on 15 October 2026, fitted
  with tracking up to that day, 49 days (seven weeks) before the flyby.
- From there Clipper travels 211 million km in 64 days to the flyby. Calculated: the length of JPL's last
  prediction before the flyby (OD099) around the Sun, over my run's span.
- The run includes one burn, JPL's planned correction on 23 November 2026. Its time, size and direction are my
  extraction from JPL's predicted path.
- For the size of such a correction: without it, JPL's solution posted 17 November passes about 590 km lower
  (Measured, my reading of JPL's own file without the burn). Without its August 2026 correction, JPL's flyby
  would have missed its aim point by about 270 km (Measured, my reading of JPL's file without the burn). These measure JPL's corrections; they say nothing about my model.
- On screen my run and JPL's trajectory are one line at this scale. Their pass heights differ by 1,488 km (next
  chapter).

**Sunlight pushed on Clipper with a steady strength for nearly two years.**
- The push factor: sunlight's push measured on a stretch of JPL's tracked path, divided by the push on a flat
  panel of 135 m² and 5,991 kg at the same distance from the Sun. 1 would be a black panel absorbing all the light;
  2 a perfect mirror.
- 135 m² is both wings' outline (116 m², Calculated from NASA's wing size [6]) plus one face of the main body.
  That the body face points at the Sun is my choice. 5,991 kg is the dry mass plus propellant on JPL's Horizons page
  [1], my sum.
- Measured: 29 fits to stretches of at least 5 days, 18 October 2024 to 5 September 2026. Median 1.09; the middle
  half lies between 1.088 and 1.105. The minimum length and the cut-off before 9 September 2026 are my choices.
- The factor also absorbs errors in area, pointing and mass, so it is a property of my model as much as of Clipper.

## 6:44 My first prediction

**My first prediction of the Earth flyby passed 1,488 km farther out than JPL's.**
- Measured: my run passes 4,716 km up, against 3,227 km in JPL's late-September prediction (OD092, my reading).
- It starts from OD094 as above and holds the push factor at 1.09 for the whole run.
- It includes the 23 November burn as JPL's late-September prediction carried it, 0.60 m/s (my extraction).
- My pass is drawn as a simple flyby curve through my closest-approach height, sharing JPL's approach direction.

## 7:08 The clue in JPL's files

**After 18 September, sunlight pushes about a third as hard in JPL's trajectory.**
- JPL's files carry positions and velocities, no forces. So I took the acceleration left in JPL's trajectory each
  day once gravity is removed, and divided it by the push on my flat model: a push factor for each day. Measured (my
  reading of JPL's file).
- Before the turn, the push in JPL's late-September prediction is 1.116. My own fit to the tracked days just before
  it, 9 to 18 September, is 1.12. Measured.
- After 18 September the push in JPL's prediction drops to 0.387, about a third, and stays there until 23 November.
  Measured (my reading of JPL's file). My fit to the tracked days 18 to 30 September gives 0.385. Measured.
- The line is JPL's late-September prediction (OD092); the rings are its tracked solution OD094.

**On 18 September, Clipper was planned to turn its solar wings 72° away from the Sun.**
- Measured (my reading of JPL's planned attitude files [2]): the wings turn between 07:17
  and 07:27 UTC on 18 September 2026, to 72° from the Sun, and back on 23 November 2026. The angles in between are interpolated.
- Turned that far, each wing faces only 31% of the light it caught before. Calculated: cos 72°.
- My flat-plate model of the two wings and the body says the push should fall to 34% to 41% of what it was before
  the turn. Measured. JPL's trajectory shows 35% (my reading of JPL's file), inside that range near the shiny end.
- Why a range: before the turn the wings face the Sun, so the push alone can't tell how much comes from the shiny
  solar cells and how much from the rest of Clipper. I tie the model to JPL's push before the turn for every choice
  of cells. Once the wings turn away, the body still gets its full push, and the choices separate.
- 41% uses typical cells that reflect 4% of the light like a mirror and scatter another 4% (my choice). 34% uses the
  most reflective cells my model allows.

## 7:21 Adding the wing turn

**With the wing turn, my prediction lands within about 130 km of JPL's pass.**
- Measured. The run starts from my fit of the push just before the turn, 1.12, and multiplies it by my plate
  model's drop while the wings are turned, following JPL's attitude plan.
- With typical cells my pass is 3,357 km up, 130 km above JPL's 3,227 km. With the most reflective cells my model
  allows it is 3,183 km, 44 km below. So "within about 130 km".
- The cells whose push is closest to JPL's put my pass 43.7 km above JPL's. Measured.
- Starting from the two-year median of 1.09 instead, the range is 65 km below to 104 km above. Measured.
- Perfectly black cells would put the pass 238 km above (on the 1.09 median). I left them out because real cells
  reflect some light.
- As a check of the rest of the model: given JPL's own push after the turn, with the same start and burn, my run
  lands 25 km from JPL's pass. Measured. That uses JPL's answer, so it is a check of my forces and burn handling.
- Nothing in these runs is fitted to JPL's pass height.
- The run uses JPL's plans. The 18 September turn was in attitude files posted from 15 July. The switch back on
  23 November comes from a file posted 20 October, after my start on 15 October.
- The burn: JPL's predictions sized the 23 November correction at 0.06 m/s in OD090 and 0.60 m/s in OD092 (my
  extraction). My runs use OD092's 0.60 m/s, the prediction they are compared with. JPL later sized it at 0.77 m/s
  (OD097, my extraction).
- How Clipper really flew: JPL posted its first fit with tracking after the flyby on 9 December 2026 (OD100). It is
  still a prediction, fitted to that tracking and carried forward. Its pass is 3,224.6 km up, by my reading of JPL's
  file, within 3 km of the late-September prediction. JPL re-sized its 23 November correction along the way and hit
  its aim. As of 21 December 2026, JPL has not posted its reconstruction of the flyby.

## 8:24 What I got, and what's next

**Working with AI and public data, I predicted Clipper's pass by Earth within about 130 km.**
- At Mars, my run from JPL's last estimate before the flyby passed 0.29 km from JPL's reconstruction. Measured.
- At Earth, my prediction with the planned wing turn landed within about 130 km of JPL's late-September
  prediction. My first prediction, with the push held steady, was 1,488 km off. Measured.
- The AI's fit mentioned at the end: the AI fitted my plate model to the push inside JPL's late-September
  prediction, tuning three unknowns (the cells' mirror-like reflection, the body's push, and the wings' scattered
  light and heat). An exact fit of three unknowns matches by construction, so it proves nothing. It took JPL's 102 m²
  of solar cells as given.
- Areas, for reference: 102 m² of solar cells, Published by JPL [7]; 116 m², both wings' outline (Calculated); 135
  m², the outline plus a body face, my model's reference area. If the cells reflected nothing like a mirror, the
  same fit would need 112 m² of wing. Measured.
- Clipper reaches Jupiter in April 2030 [1], with 49 Europa flybys planned [1, 6].

---

## What the model leaves out

- **Small speed steps that no public plan lists.** My long prediction from after Mars leaves them out, and they
  account for most of its miss.
- **A navigation team's re-aiming.** JPL re-fits the orbit every few weeks and corrects it with burns. My runs are
  never re-aimed, so any error they start with stays.
- **Clipper's real shape for sunlight.** Most runs use one push factor for the whole craft. Only the wing-turn runs
  use a flat-plate model of two wings and a box, with cell reflectivities I assumed. That model has no antenna,
  booms or frames, no ageing of surfaces, and no heat given off by the craft. These are named, not sized.
- **The sideways push while the wings are turned.** My reading of JPL's file shows a small part of the push 7.4°
  off the Sun line. My runs push only along the Sun line.
- **Shadows other than Earth's.**
- **Relativity** in the Sun's gravity, which the toolbox does not model. Calculated, a rough upper estimate that I did not fly: about 0.7 km over 87 days.
- **The newest planet table.** The toolbox uses DE430, older than DE440s, the table NAIF distributes with Clipper's files [2]. It puts Mars
  about 0.1 km from the newer table's position, by my comparison.
- **JPL's reconstruction of 3 December.** It is not posted yet, as of 21 December 2026. My seven-week Earth
  predictions are compared with JPL's late-September prediction. The four of JPL's predictions I read, from then to
  its 9 December fit, agree within about 3 km,
  so the reconstruction should move my gaps by a few km at most.

The code behind every chapter, with the data and the equations, is the Live Script in this folder,
`europa_clipper_companion.m` (see `README.md` to run it).

## References

1. JPL Horizons, Europa Clipper (target −159): trajectory tables, the object page (launch, arrival, the 49 Europa
   flybys, mass and dimensions) and the planets' body data. https://ssd.jpl.nasa.gov/horizons/
2. NASA/JPL Navigation and Ancillary Information Facility (NAIF), Europa Clipper kernels: the navigation solution
   files (directory listing read 13 December 2026) and the planned attitude files; DE440s planet table; read with
   NASA's SPICE toolkit. https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/
3. A. Cangahuala, et al., "Europa Clipper: First Year of Space Flight Operations", *Journal of Space Operations &
   Communicator* 21(1), 2026, Fig. 3 (launch C3, Earth-flyby height and speed).
   https://www.opsjournal.org/DocumentLibrary/Uploads/EC_FirstYearofOps_URSfinal.pdf
4. J. Senent, E. Pellegrini, B. Buffington, T. Goodson, "Europa Clipper Mission Analysis: Interplanetary Trajectory
   Design", IAC-23 C1.6, 2023 (abstract).
   https://iafastro.directory/iac/archive/browse/IAC-23/C1/6/79155/
5. NASA, "NASA's Europa Clipper Uses Mars to Go the Distance", 25 February 2025.
   https://www.nasa.gov/missions/europa-clipper/nasas-europa-clipper-uses-mars-to-go-the-distance/
6. NASA Science, Europa Clipper pages: Mission Overview, Mission FAQ, Meet Europa Clipper, Europa Up Close, Why
   Europa: Evidence for an Ocean, Why Europa: Ingredients for Life. https://science.nasa.gov/mission/europa-clipper/
7. NASA/JPL, Europa Clipper press kit, Spacecraft (solar array area).
   https://www.jpl.nasa.gov/press-kits/europa-clipper/mission/spacecraft/
8. FIBA, *Official Basketball Rules 2026*, Art. 2.1 (court 28 m by 15 m).
   https://assets.fiba.basketball/image/upload/documents-corporate-fiba-official-rules-2026-v1-0.pdf
9. NGA, *World Geodetic System 1984*, NGA.STND.0036 (Earth's equatorial radius and flattening).
10. MathWorks, MATLAB Aerospace Toolbox: `propagateOrbit` numerical propagator, with the DE430 planet table and the
    GMM-2B (Mars) and EGM2008 (Earth) gravity fields.

## Image credits

- Trajectories: NASA/JPL Horizons and NAIF.
- Earth: NASA Blue Marble.
- Mars: USGS Astrogeology (Viking colour mosaic).
- Jupiter: NASA/JPL/Space Science Institute (Cassini global map).
- Europa: USGS Astrogeology (Voyager–Galileo SSI global mosaic).
- Spacecraft model: NASA, Europa Clipper scale model 2025D (D. Doody), CC0.
- Stars: Yale Bright Star Catalogue.
- Milky Way: NASA/Goddard SVS; Gaia DR2, ESA/Gaia/DPAC.

Not affiliated with or endorsed by NASA or JPL.
