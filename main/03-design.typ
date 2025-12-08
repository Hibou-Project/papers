#import "@preview/hei-synd-report:0.1.1": *
#import "/metadata.typ": *
#pagebreak()

= Project's structure

To keep a consistent pace, as well as a good quality of work for the people that may be
taking on the project later, we have defined an overall structure for the project.


== External Tools

To facilitate the usage, collaboration and sharing of resources, we have used some external
tools. Namely, a git repository for version control, a password manager for sensitive data,
and some cloud platforms for model hosting and experiment tracking.

=== GitHub

GitHub has been designated as the main platform for code-hosting and version control.
The choice has been made due to its already wide adoption within the team.
It has been used to host AI/ML code and notebooks, as well as the main part of the project
(the server), the documentation and this report you are reading.

=== Bitwarden

Bitwarden is the platform we used to store general secrets, such as IDs and passwords for
various services (i.e.: HikVision, Dante...).

=== Hugging Face

Hugging Face has proven to be very reliable, while being free and offering a large storage
for datasets and models hosting. Thanks to its usage, we were able to easily share datasets,
and reuse them on different platforms (locally, ESIEA's JupyterLab, etc.).

=== WandDB

== Hardware

== Software

The very first day of the project, we established an overall design of the software, as we
were thinking about the different components that would be needed to achieve the goals of the
project. Deciding what would be the different parts of the software, and their overall interactions,
helped us efficiently split the work between the different team members, and have a quick start.
Here is the basic design that we came up with:
