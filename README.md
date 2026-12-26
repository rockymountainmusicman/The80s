# The80s

A 1986-style digital multi-effect as a VST3 and standalone app: 30 programs, memories 1-30 (the presets) and 31-90 (yours), a
front panel with a 2 x 16 character display, and the original's converter sound: 31.25 kHz sampling, 16-bit words and 12 kHz filters
(the **Vintage converters** switch; off runs the same programs at full quality). One effect input (both sides summed) and a stereo
effect output; the direct signal is mixed in by **Balance**, then **Out Lvl**. It is also built into The Workshop.

The programs, their parameters, ranges and preset values follow the published preset program list of a classic 1986 rack unit.
The sound is an independent design built around those specifications: it is not the original's code, and The80s is not affiliated
with or endorsed by the maker of that unit.

## The programs
| # | Program | Parameters |
|---|---|---|
| 1-4 | REV 1 HALL, REV 2 ROOM, REV 3 VOCAL, REV 4 PLATE | Rev time 0.3-99 s, High (treble decay ratio), Delay (pre-delay), HPF, LPF |
| 5, 6 | EARLY REF. 1 / 2 | Type (hall, random, reverse, plate), Room size, Liveness, Delay, LPF (E/R 2 is denser) |
| 7 | DELAY L,R | Left and right delays (to 500 ms) and feedback (-99..+99 %), High |
| 8 | STEREO ECHO | As Delay L,R with the feedback crossing sides (to 250 ms) |
| 9, 10 | STEREO FLANGE A / B | Mod frq, Mod depth, Mod dly, F.B gain |
| 11, 12 | CHORUS A / B | Mod frq, DM depth (delay), AM depth (amplitude) |
| 13 | STEREO PHASING | Mod frq, Mod depth, Mod dly |
| 14 | TREMOLO | Mod frq, Mod depth |
| 15 | SYMPHONIC | Mod frq, Mod depth |
| 16, 17 | GATE REVERB, REVERSE GATE | Early-reflection programs: Type, Room size, Liveness, Delay, LPF |
| 18 | ADR-NOISE GATE | Trg level, Trg dly, Trg mask, Attack, Decay, Decay level, Hold, Release, MIDI trg |
| 19 | COMPRESSOR | Trg level, Trg dly, Trg mask, Attack, Hold, Hold level, Release, MIDI trg |
| 20 | REVERB & GATE | Reverb, then a gate: Trg level, Hold, Release, MIDI trg |
| 21, 24 | PITCH CHANGE A / D | Pitch -12..+12, Fine, Delay, F.B gain, Base key (MIDI notes set the interval) |
| 22, 23 | PITCH CHANGE B / C | Two voices (B) or left / right voices (C): pitch, fine and delay each |
| 25, 26 | FREEZE A / B | A 500 ms sampler: Rec mode (manual / auto), Trg dly, Record, Over dub, Play; A: Start, End, Input trg; B: Pitch, Fine, Base key |
| 27 | AUTO PAN | Pan speed, Direction, Depth |
| 28 | TRIGGERED PAN | Trg level, Trg dly, Trg mask, Attack, Panning, Release, Direction, L/R balance, MIDI trg |
| 29 | DELAY VIBRATO | Trg level, Vib dly, Vib rise, Vib frq, Vib depth, MIDI trg |
| 30 | PARAMETRIC EQ. | HPF, Mid frq / gain / Q, Hi frq / gain / Q, LPF, Dly |

## The front panel
* **PARAMETER** steps through the program's parameters; **-** / **+** (or the **DATA** knob) change the one on the display.
  On RECORD / OVER DUB / PLAY, **+** carries it out.
* **BALANCE** shows Balance, press again for Out Lvl. **UTILITY** shows the Vintage converters switch.
* **MEMORY - / +** choose a memory number (it blinks until recalled), **RECALL** loads it, **STORE** saves the current settings in
  31-90. Your memories are kept in *AppData / Roaming / The80s / memories.xml* and shared by every copy of The80s on the computer.
* **TRIGGER** is the foot trigger: it fires the gates, pans and delay vibrato, and plays the freeze. **BYPASS** passes the direct
  signal only. **INPUT** sets the level into the converters (the top LED is the A/D clipping).
* Below the panel, every parameter of the current program is also shown as a slider, with Balance, Out Lvl and a memory list.

## MIDI
Notes trigger the gates, pans and delay vibrato (with MIDI TRG on), play the freeze, and with BASE KEY set, set the pitch change
interval (note minus base key) and the freeze's playback pitch. C3 is MIDI note 60.

## Presets
The preset bar above the sliders (next to Vintage converters) lists **Your presets**: snapshots of every setting, on top of the memories. **<** and **>** step through them. **Save** asks for
a name and stores all the current settings in `Documents / Umberfield Presets / The80s` (a small `.ufxpreset` file, safe to copy to another
computer); **Delete** moves one of your presets to the trash, and **Open the presets folder** shows them. The same presets appear in
the The80s built into The Workshop.

## Build
Push to GitHub; the Actions workflow builds the VST3 and standalone app (Windows, macOS, Linux) with JUCE 8, runs the DSP test
(every program at 31.25 and 48 kHz, reverb decay time, delay times, pitch change, freeze, parametric EQ, the converters, the noise
gate) and builds a Windows installer. Manufacturer: Umberfield Audio (`uFx1`), plugin code `T80s`.

    cmake -B build -DCMAKE_BUILD_TYPE=Release
    cmake --build build --config Release
    ctest --test-dir build -C Release

## Installing (Windows, Mac and Linux)

Every push builds all three on GitHub. Open the run under **Actions** and download from its artifacts:

- **The80s-Windows** (from *Build*): run `The80s-Setup.exe`. The VST3 goes to `C:\Program Files\Common Files\VST3\Umberfield Audio`, the app to
  `C:\Program Files\Umberfield Audio`, with a Desktop shortcut if you want one.
  A copy from before the Umberfield Audio folder is removed. The bare VST3 is in the download too.
- **The80s-Mac** (from *Build Mac*): open `The80s-Mac.pkg`, for Intel and Apple Silicon, macOS 11 or later. It installs the VST3, the Audio
  Unit (Logic, GarageBand), and the app in *Applications / Umberfield Audio* with a Desktop shortcut if you want one. It is not signed with an Apple developer account, so the first time macOS
  blocks it: open *System Settings > Privacy & Security* and click *Open Anyway*.
- **The80s-Linux** (from *Build*): unpack `The80s-Linux.tar.gz` and run `./install.sh`. The VST3 goes to `~/.vst3/Umberfield Audio`, the app to
  the applications menu, with a Desktop shortcut if you want one.
  `./install.sh --uninstall` removes it. Built on Ubuntu 24.04 (needs glibc 2.39 or later).

## Bookends

The strip along the bottom puts the two amplifiers of Umberto's hand-built pedal around the whole plugin: a MOSFET booster with a
fixed 5k resistor in front and a Fetzer Valve JFET stage behind, with a volume knob ahead of the JFET. It is off by default and then a plain wire, so songs
saved before it sound the same. **Volume** at 0 dB is as loud as without Bookends; higher is louder and warmer. Switched on, the
two stages add about one sample of delay (0.02 ms), which is not reported to the host. Factory presets leave the strip as it is.
