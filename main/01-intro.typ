#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "@preview/hei-synd-report:0.1.1": *
#import "/metadata.typ": *
#pagebreak()

= Introduction

== Summary

The Hibou Project is a passive drone detection system designed by Adrien DERACHE, Pierre GOUBAUD and Nicolas BADIN
(2025-2026). The project originally started in 2022 and has been improved over the years.

The goal of the project is to detect, locate and identify UAV/FPV drones. To achieve this task, we are using high
quality parabolic microphones to be able to get the sound produced by the brushless motors. Audios are then internally
amplified, then converted into a digital signal to be analyzed by an AI designed to detect drones.

Once a drone has been detected, an angle is given by the system, and the PTZ camera checks the drone and gives real-time
video feedback to the user. The drone is automatically tracked by the PTZ camera thanks to an AI.

== History

- First work in 2022
- First prototype in 2023, ability to detect drones up to 500m in a noisy environment (according to previous reports).

== Hands on the project

Make the system work again was a complicated task due to the lack of documentation and reliable information. The
microphones were partially working along with the Hasseb ADC. Unlike what was written on the official documentation, it
was technically impossible to make the microphones work with the AVIO-I2 ADC.

We were unable to run the given software that has been developed to work only on Windows.

We have finally been able to run the software after heavy study and code rewrite.

== Team organisation

For the year 2025-2026, the team is made up of three hard-working engineers. To work with efficiency, we have integrated
an ice-breaker and other "agile" methods into our daily routine.
