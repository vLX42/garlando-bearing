# HANDOVER

Context for an AI agent picking this project up cold. Read this before touching
anything. It covers what is known, what is guessed, what has already been ruled
out, and where the landmines are.

---

## 1. State

A print-in-place replacement bearing for Garlando foosball tables. Geometry is
done and verified in the mesh. **Nothing has been printed or played on yet.**
The next real step is a physical test print, not more modelling.

Files:

| file | what |
|------|------|
| `garlando_bearing.scad` | the wrapper. All project-specific work lives here. |
| `Bearing_Generator.scad` | third-party, generates the bearing internals. **See §5 before touching.** |
| `stl/garlando-bearing-dumbbell.stl` | the recommended print |
| `stl/garlando-bearing-balls.stl` | ball-element variant, prints worse |
| `docs/profile.svg` | cross-section diagram |

---

## 2. The part and the table

The original is a one-piece black plastic cartridge marked `INT` on one face,
press-fitted into the cabinet wall, one per rod end, 16 per table. Rods are
15.9 mm steel. When the cartridges wear, the rods rattle and squeak.

**It is a plastic-race ball bearing, not a housing with a steel bearing inside
it.** Steel balls run directly between moulded plastic races. This was
established from photographs of the original: one face shows a protruding hub,
which is the rotating inner race. Do not model a hub onto a static part.

The bearing is retained axially by **cover plates**, not by any feature on the
bearing itself. The ø31 ends pass through the plate holes; the ø36 collar is
captured between the plates. This is why:

- there is no internal lip or end stop, and there must not be. It was requested
  once and correctly withdrawn as unprintable. The plates do that job.
- **the band width is the critical dimension**, not the end length. Band too
  wide and the bearing will not seat at all. Band too narrow and it rattles
  axially, which is the fault being fixed.

Buying originals instead: garlando-shop.com, billard.dk, garlando-tables.co.uk.
Roughly 7 EUR for four. This is a legitimate answer if printing keeps failing.

---

## 3. Dimensions and where they came from

    ø31 x 4 mm  |  ø36 x 11 mm  |  ø31 x 4 mm      19 mm total, ø16.2 bore

| dimension | value | confidence | source |
|-----------|-------|-----------|--------|
| band ø | 36.0 | **high** | manufacturer spec (bce-ag.ch) |
| total height | 19.0 | **high** | manufacturer spec |
| rod ø | 15.9 | **high** | Garlando standard, 16 mm nominal |
| ends ø | 31.0 | **high** | owner-stated, then independently confirmed photogrammetrically (see below) |
| end length | 4.0 | **medium, ±0.4** | photogrammetry only |
| band width | 11.0 | **medium, ±0.6** | photogrammetry only, = 19 - 2*end |
| bore | 16.2 | design choice | 15.9 + 0.3 slip fit |
| shoulder chamfer | ~1.2 | **suspected, not modelled** | see §7 |

### The measurement method, because it matters

Measured from an exploded product photo (white background, near-orthographic,
axis horizontal), using **the ø36 band as the only scale input**. Everything
else falls out of that.

The validation: the narrow sections then measure **30.8-31.9 mm across a
threshold sweep (130/150/170)**. ø31 was never fed into the calculation, so
that is an independent confirmation, and it is what makes the axial numbers
trustworthy.

| threshold | narrow ø | band plateau | ends |
|-----------|----------|--------------|------|
| 130 | 30.97 / 31.56 | 10.75 | 4.21 / 3.74 |
| 150 | 30.92 / 31.85 | 10.62 | 4.15 / 3.69 |
| 170 | 30.79 / 31.47 | 9.96 | 4.08 / 3.40 |

4 + 11 + 4 = 19 exactly, which is almost certainly the design intent.

**Use plateau lengths, not silhouette edges.** For a cylinder tilted by θ, the
full-height plateau spans exactly `L·cos(θ)`, so a few degrees of camera
rotation costs 0.5%. Silhouette edges inflate by `R·sin(θ)`, which is much
larger and unrecoverable without knowing θ.

**A caliper photo of the part is NOT measurable** and one was already tried and
abandoned. Black part against shadow, no scale in frame (the caliper display
was out of shot), and worst of all the camera looked down at the part, so the
axial direction, the one direction that mattered, was the foreshortened one.
Do not spend effort re-attempting this. If better numbers are needed, ask the
owner to put a caliper on the band shoulder-to-shoulder and report the number.
Then `end_h = (19 - band) / 2`. That is a thirty-second job for them.

---

## 4. The one non-obvious constraint

**You cannot generate the bearing at ø36 and cut the ø31 steps into it.**

| generated at | raceway reaches | ø31 step at r=15.5 |
|--------------|-----------------|--------------------|
| ø36 | ø31.55 | breached by 0.28 mm, elements escape |
| ø31 | ø27.80 | 1.60 mm of solid race remains |

The dumbbell elements are widest at their axial ends, which is exactly where
the 4 mm steps are. There is no cutting your way out of it.

So: the bearing is generated at **ø31** and the ø36 band is added as a
**collar** `union()`ed around the middle. It fuses into a single outer race
(verified: it comes out as one body, not two). Side benefit: the outer race is
4.1 mm thick through the middle where the load is, against 2.2 mm for a plain
ø36 bearing.

Cost: `Bearing_Generator.scad` hard-couples element diameter to `(od - id) / 3`,
so generating at ø31 gives ø3.7 elements rather than ø4.95. With 19 of them
running the full 19 mm height, load per element is trivial for a foosball rod.
This trade was made deliberately.

---

## 5. LICENSING. READ THIS.

`Bearing_Generator.scad` is by **Koolm**, published free on MakerWorld:
https://makerworld.com/en/models/1083205-bearing-generator-parametric-ball-bearings

It is under the **Standard Digital File License**, which prohibits sharing,
sub-licensing, selling, renting, hosting, transferring or distributing the file
or **any derivative work** in any digital or physical format, explicitly
including hosting on other platforms and cloud repositories. Attribution does
not change any of that. Credit is not a licence.

**Every STL in this repo is a derivative work of that file.**

It is here because the repo owner **obtained Koolm's express permission**. That
permission covers **this repository only**.

Therefore:

- Do **not** copy `Bearing_Generator.scad` into another project, another repo,
  a gist, a paste, or a tool output.
- Do **not** advise anyone that a disclaimer, a credit line, or an attribution
  note makes redistribution acceptable. It does not.
- Do **not** publish the STLs anywhere else on the assumption that the
  permission travels. It does not.
- If someone wants it elsewhere, the answer is: download it free from his
  MakerWorld page and ask him yourself.

MakerWorld pays creators on downloads and prints. Re-hosting quietly takes that
away from him. Linking sends it to him. This is why the link is the real credit.

Everything else in the repo is MIT.

If this constraint ever becomes a blocker, there is a clean-room option: a
standalone bearing module was written during development with no Koolm code in
it (own dogbone profile, own radial split, `elem_d` free rather than coupled to
`od`, BOSL2 only). It rendered correctly: 19 bodies, ø4.0 elements, 1.45 mm
race walls, 0.55 mm interlock engagement per side. It is not in this repo
because the owner preferred to credit Koolm rather than reimplement his work.
That preference should be respected unless the owner changes it.

---

## 6. What has been verified, and how

All checks are mesh-level via `trimesh`, not eyeballed:

- **36.0 x 36.0 x 19.0** bounding box.
- **Dumbbell: 21 separate bodies** = outer race + collar (fused, one body),
  inner race, 19 elements. All free.
- **Ball: 3 bodies.** This is not a bug, see §7.
- Outer profile sectioned at multiple heights: ø31 at z=0..4, 45° flare
  z=4..6.5, ø36 z=6.5..15, ø31 z=15..19.
- Bore 16.20, giving 0.30 mm on a 15.9 rod.
- ~12 g per bearing, ~190 g for a set of 16.

Re-run these after any geometry change. Body count is the single most
informative check: if elements fuse to a race, the count drops.

---

## 7. Open items

1. **Shoulder chamfer, ~1.2 mm, not modelled.** The measured profile takes 5-6
   px to climb from 31 to 36, consistently, at every threshold. That is too
   wide to be antialiasing, so the original almost certainly has a real chamfer
   on both shoulders. The current model has only the printable 45° flare on the
   bed side. **If a test print does not seat fully, this is the first thing to
   add.**

2. **`end_h` is ±0.4 mm.** Resolvable in thirty seconds with a caliper on the
   band. See §3.

3. **Never printed.** Everything here is geometry. The real unknowns are
   whether it fuses, whether it seats, and whether ABS-CF races survive slap
   shots. Print one, put it on a goalkeeper rod, play on it for a few weeks.

4. **The ball variant prints as 3 bodies**: both races free, but all 14 balls
   fused to a sacrificial support ring beneath them (0.12 mm engagement). By
   design, not a defect. Snap each ball off, slide the ring out through the
   bottom face; the balls stay captive in the torus groove. But a sphere leaves
   that ring at a near-horizontal tangent and flares to full width over 2.35 mm,
   so in ABS-CF in a hot enclosure the undersides will droop. Also the inner
   race drops to 0.98 mm at the ball plane, about two perimeters, though it is
   backed by the steel rod so it is in compression rather than bending. The
   generator defaults to dumbbell and calls itself FDM-optimised for a reason.
   The owner asked for balls twice; the caveats were given and the file was
   provided anyway. That is the right balance. Do not silently substitute.

---

## 8. Dead ends. Do not re-litigate these.

- **No existing model exists.** Thingiverse, Printables, MakerWorld, Cults,
  STLFinder and yeggi were all searched, in English, German and Italian. The
  near misses are all for other tables: Arco-Falc Milano (plain bushing, no
  balls), Harvard (grommet), Tornado (different mounting), Escalade. Nothing
  fits a Garlando. Cross-brand does not rescue it: even within Garlando, the
  G-series uses a completely different 55 mm two-piece bushing.
- **Oil seals are not a substitute** despite looking almost identical in a
  reverse image search. An oil seal has a rubber lip designed to grip the
  shaft. On a foosball rod it is a brake.
- **v1-v4 were wrong architectures**, built before the part was understood:
  threaded through-wall shells, a plain-bore bushing, a flanged cartridge.
  All discarded. The current construction is the only one that satisfies the
  envelope and keeps the raceway closed.
- **Steel balls via Conrad assembly: the arithmetic nearly works but the groove
  is wrong.** Push the inner race aside and the crescent opens to 4.93 mm, so
  3/16" (4.7625 mm) steel balls pass and 5.0 mm balls do not. But the
  generator's groove is sized for its own printed elements: groove-to-groove is
  5.43 mm, so a 3/16" ball has 0.67 mm of radial play and the bearing rattles.
  Sizing it properly needs a custom module, because the generator hard-locks
  ball diameter to `(od - id) / 3` and you cannot have ø31 outside, ø16.2 bore
  and a 4.76 mm ball at once. Roughly 0.10 mm play and ~1.27 mm race walls
  looked achievable. Not attempted. **Pausing the print to drop balls in does
  not work**: the ball would stand 2.38 mm proud with 9.5 mm of print left, and
  the nozzle would drag past 14 of them. No pause is needed anyway, since the
  races do not interlock without balls (inner race max r 10.57 slides straight
  through outer race min r 13.03).

---

## 9. Environment

```
git clone https://github.com/BelfrySCAD/BOSL2.git   # BSD-2-Clause, .gitignored
openscad -o bearing.stl garlando_bearing.scad
```

OpenSCAD 2021.01 was used. `Bearing_Generator.scad` must sit alongside the
wrapper.

**Gotcha:** the generator asserts `fd` is defined even when `flange = false`.
Pass `fd` and `fw` anyway or it fails with "Invalid bearing info supplied".

Parameters at the top of `garlando_bearing.scad`: `bore`, `step_d`, `band_d`,
`total_h`, `end_h`, `element`, `clearance`, `bottom_chamfer`, `top_chamfer`.

```
openscad -o b.stl -D 'end_h=3.75' -D 'element="ball"' garlando_bearing.scad
```

The ball variant renders slowly (minutes) and produces a large mesh. It was
shipped at `$fs=0.35, $fa=4` to keep the repo lean, verified unchanged.

---

## 10. Working with the owner

They have the physical part, a caliper, and an ABS-CF printer. **Ask for a
measurement rather than estimating one.** Every dimension guessed in this
project turned out wrong; every dimension they measured or that was derived
from a validated scale turned out right. The 3 mm end length was an early
guess and it was off by nearly a millimetre per end, which is enough to cause
exactly the rattle the project exists to eliminate.

Print settings, break-in and lube are in `README.md` and are not repeated here.
The short version: chamfered end down, elephant foot compensation 0.15-0.2 mm,
break it loose dry before lubing, silicone spray only.
