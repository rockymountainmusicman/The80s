# Notes
DSP: Source/dsp (JUCE-free): E80Programs.h (the 30 programs, their parameters, ranges and defaults), E80Dsp.h (the engine: one
algorithm family per program type), E80Vintage.h (12 kHz filters, 31.25 kHz resampling, 16-bit words). Tested by tests/DspTest.cpp.
The same files (minus createPluginFilter) are in TheWorkshop/Source/effects/the80s: keep them in step.
