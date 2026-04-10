#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "@preview/hei-synd-report:0.1.1": *
#import "/metadata.typ": *

#set heading(numbering: none, outlined: false)
= Summary

The Hibou Project is a passive drone detection system designed by Nicolas BADIN, Adrien DERACHE and Pierre GOUBAUD
(2025-2026). The project originally started in 2022 and has been improved over the years.

The goal of the project is to detect, locate and identify UAV/FPV drones. To achieve this task, we are using high
quality parabolic microphones to be able to get the sound produced by the brushless motors and its blades. Audios are
then amplified, then converted into a digital signal to be analyzed by an AI designed to detect drones.

Once a drone has been detected, an angle is given by the system, and the PTZ camera checks the drone and gives real-time
video feedback to the user. The drone is automatically tracked by the PTZ camera thanks to an AI.

We gracefully thank our teachers #link("https://www.linkedin.com/in/rexy74/")[Mr. REY Richard], #link(
  "https://www.linkedin.com/in/matthieu-le-berre-951a1289/",
)[Dr. LE BERRE Matthieu], #link("https://www.linkedin.com/in/manuel-clergue-36a51828/")[Dr. CLERGUE Manuel], #link(
  "https://www.linkedin.com/in/franck-crison-96872817/",
)[Dr. CRISON Franck], #link("https://www.linkedin.com/in/frederic-arrighi-35150cn/")[Mr. ARRIGHI Frédéric], #link(
  "https://www.linkedin.com/in/thibautbellanger/",
)[Dr. BELLANGER Thibaut], #link("https://www.linkedin.com/in/thibault-lavainne/?locale=en")[Mr. LAVAINNE Thibaut] and
#link(
  "mailto:jean-hugh.thomas@univ-lemans.fr",
)[Dr. THOMAS Jean-Hugh] for their support and help.

#pagebreak()
