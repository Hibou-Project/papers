#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "@preview/hei-synd-report:0.1.1": *
#import "/metadata.typ": *
#pagebreak()

= Introduction

This project is the continuation and enhancement of a drone detection system initially developed at ESIEA. The system
utilises an array of microphones to capture and process environmental sounds, enabling the detection of drones within a
specified range. \
The project originates back to 2022, with a first prototype achieved in 2023, capable of detecting drones up to 500 m.
However, resuming the development presented some challenges: incomplete documentation, unreliable information, and
software compatibility issues. More specifically, the microphones and Hasseb ADC were partially functional, contrary to
the provided documentation. Moreover, the original software was designed exclusively for Windows, which was incompatible
with our team's workstation setups. \
After study and code rewrites from scratch, we successfully recreated the main software. Our current focus is on a
comprehensive modernisation aiming to enhance reliability and introduce new features and a working AI Audio/Vision
detection. \
For the 2025-2026 academic year, our team consists of three dedicated engineers: Nicolas BADIN, Adrien DERACHE, and
Pierre GOUBAUD, and Timothé DURAND who joined our team during the second semester.


== Motivation and goal

Drones have always been in the military field since the beginning of the 2000s. Most of them were designed to operate a
thousand kilometers away from the remote control. The drones were relatively large and operated at high altitude in a
clear field. Since the war in Ukraine, the face of the battlefield has entirely changed. Instead of relying on military
drones, the different armies are using thousands of commercial drones that can be built in a few hours by a child of ten
years old at low cost. Previously, drones were mainly used for recognition or for high-precision strikes at high
altitude, but they are now used as kamikazes, either controlled remotely a few hundred meters away or with full offline
capabilities thanks to AI or predefined GPS-based flight paths.

Even though those drones don't match any military grade, they are still powerful, beginning with their ability to be
relatively quiet and very fast at changing direction.

With the fast-changing rules of war, one major concern is to locate the drones and destroy them before they can kill
you. With this project, we hope to give a solution that would lead to an efficient system to save lives/buildings on
battlefields.

It can also be used for a non-military usage, for example, in highly sensitive areas like airports or ports...
