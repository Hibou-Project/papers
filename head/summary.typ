#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "@preview/hei-synd-report:0.1.1": *
#import "/metadata.typ": *

#set heading(numbering: none, outlined: false)
= Summary

The Hibou Project is a passive drone detection system designed by Adrien DERACHE, Pierre GOUBAUD and Nicolas BADIN
(2025-2026). The project originally started in 2022 and has been improved over the years.

The goal of the project is to detect, locate and identify UAV/FPV drones. To achieve this task, we are using high
quality parabolic microphones to be able to get the sound produced by the brushless motors and its blades. Audios
are then amplified, then converted into a digital signal to be analyzed by an AI designed to detect drones.

Once a drone has been detected, an angle is given by the system, and the PTZ camera checks the drone and gives real-time
video feedback to the user. The drone is automatically tracked by the PTZ camera thanks to an AI.

#pagebreak()
