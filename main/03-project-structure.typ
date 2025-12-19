#import "@preview/hei-synd-report:0.1.1": *
#import "/metadata.typ": *
#pagebreak()

= Project's structure

To keep a consistent pace, as well as a good quality of work for the people that may be taking on the project later, we
have defined an overall structure for the project.

== External Tools

=== GitHub

GitHub is a powerful, collaborative platform designed to streamline software development and code sharing. It provides
developers with a centralized space to host, review, and manage code repositories using Git, the industry-standard
version control system. GitHub’s intuitive interface and robust features such as pull requests, issue tracking, and
project boards make it easier for teams to collaborate, track changes, and maintain high-quality codebases.

Here are listed the repos:

- *Hibou-Server*: Main repository that controls the PTZs and ADC devices and runs AI inferences.
- *Hibou-Client*: Software used by the operator to manage the system.
- *AI*: AI work and draft, notebooks for training, etc.
- *documentation*: Repository for the documentation. Available at #link(
    "https://pst4hibou.github.io/documentation/",
  )[https://pst4hibou.github.io/documentation/]
- *.github*: GitHub repository configuration.
- *guignol*: Used for moving drone in the PST room.
- *papers*: Where this document is tracked.

*Link:* #link("https://github.com/PST4Hibou")[Hibou-Project]

=== Vaultwarden

For our project, we selected Vaultwarden as our password management solution to ensure both security and efficiency.
Vaultwarden’s open-source nature aligns with our commitment to transparency and trust, allowing us to verify its
security practices and customize its features as needed. Its robust encryption and zero-knowledge architecture guarantee
that sensitive credentials—such as passwords, API keys, and access tokens—remain secure and accessible only to
authorized team members. Vaultwarden is the platform we used to store general secrets, such as IDs and passwords for
various services (i.e.: HikVision, Dante...).

*Link:* #link("https://bw.esiea.fr/#/login")[Vaultwarden ESIEA]

=== Hugging Face

For our project, we selected Hugging Face as our platform for storing and managing our custom machine learning models
and datasets. Hugging Face’s robust infrastructure and user-friendly interface provide a seamless experience for
hosting, versioning, and deploying models at scale. For the firsts month we uploaded more than 700 GB of data without
any issue.

Hugging Face has proven to be very reliable, while being free and offering a large storage for datasets and models
hosting. Thanks to its usage, we were able to easily share datasets, and reuse them on different platforms (locally,
ESIEA's JupyterLab, etc.).

*Link:* #link("https://huggingface.co/Hibou-Foundation")[Hugging Face]

#pagebreak()

=== JupyterLab on ESIEA Servers

We used JupyterLab hosted on ESIEA servers for our model training and experimentation. JupyterLab provides an
interactive environment that allows us to write and execute code in a modular fashion, making it easier to test
different approaches and visualize results in real time. The ESIEA servers offer the necessary computational resources
to handle large datasets and complex models, enabling efficient training and evaluation of our machine learning
algorithms.

We are able to train on multiple A10 GPUs.

=== Wandb

For our project, we integrated Weights & Biases (Wandb) as our experiment tracking and model monitoring platform.
Wandb’s intuitive interface and powerful features allow us to log, visualize, and compare experiments in real time,
making it easier to track model performance, hyperparameters, and training metrics.

*Link:* #link("https://wandb.ai/cqsv20ajs")[Wandb]

=== Discord

Discord is a chat platform to communicate, used by a lot of users. In our school, everyone use it due to the possibility
to create servers for different projects or clubs, in an organized fashion. We used to discuss ideas, share files, and
links in a more structured way, rather than long conversation.

*Link:* #link("https://discord.com/app")[Discord]

We also use a Signal Group for more urgent matters and discussions.

== Software

The very first day of the project, we established an overall design of the software, as we were thinking about the
different components that would be needed to achieve the goals of the project. Deciding what would be the different
parts of the software, and their overall interactions, helped us efficiently split the work between the different team
members, and have a quick start. Here is the basic design that we came up with:

#align(center)[
  #image("../resources/svg/SW_Chain_Schema.svg", width: 96%)
]

#pagebreak()

== Hardware

We inherited the hardware used in previous years. We kept the microphones but replaced the ADCs with a single one for
simplicity and practicality. The current hardware setup is as follows:
- 6 x Parabolic Microphones
- 1 x Amplifier/Phantom Power Supply/Analog to Digital Converter (ADC)
- 1 x PTZ Camera from HikVision
- 1 x Network Switch
- 1 x Server to run the software and AIs

#v(1em)

#align(center)[
  #image("../resources/svg/HW_Chain_Schema.svg", width: 100%)
]

Our current architecture works as follows: The Yamaha Tio1608-D audio receiver gives power to the parabolic microphones
through the Phantom Power (+48V). The signal is amplified and then converted to digital by the internal Analog to
Digital Converter (ADC).

The digital data are then sent to the decision server by using the open AES67 protocol. The audio enters into a process
that tells if a drone has been detected, as explained earlier above. Once an angle has been estimated by the software
part, the decision server sends an HTTPS/POST request to the PTZ camera by using traditional network wires.

The client has not been implemented yet but allows the user to have a global view of the system and get real-time
feedback. The communication might be under HTTPS.

*More details about DANTE protocol:*

#link("https://en.wikipedia.org/wiki/Dante_(networking)")[Dante protocol] allows the delivery of uncompressed,
multi-channel, low-latency digital audio over a standard Ethernet network using Layer 3 IP packets. Today the protocol
is maintained by the company Audinate.

The Dante protocol is probably a great protocol for professionals, but for custom usage things are getting so much
harder since it's a proprietary one. Using this protocol is not an easy task, especially on Linux, which has no official
support.

Why do we keep this protocol? We have tried to get rid of it unsuccessfully. As far as we know, there is no audio
receiver that matches our needs with outputs that support open protocol.

What is the usage of the Dante protocol? The Yamaha Tio1608-D is a great device with many possibilities already
built-in, such as phantom power, amplification… All those features are remotely manageable by using the Dante Controller
software (only on Windows). For instance, we can select on which inputs we want the phantom power on and the
amplification level we want.

At the end, what is the best solution? For now, there is no perfect solution. We managed to fit our need by reversing
the protocol and by using open-source python modules like: #link(
  "https://github.com/chris-ritsen/network-audio-controller",
)[
  network-audio-controller
] or #link("https://github.com/teodly/inferno")[
  inferno
]. Those tools covered almost all our needs. For the auto-discovery feature, we still need to implement our solution
using pyshark. We know that it's not the best solution, and we planned to add the missing feature to the community
project to have better code and structure quality. The best of the best are still trying to find a device that supports
open protocol to have a better support and increase the reliability of the system.
