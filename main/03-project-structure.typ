#import "@preview/hei-synd-report:0.1.1": *
#import "hardware/template.typ": conf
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

- *Hibou-Server*: Main repository for PTZ & ADC devices control, and runs AI inferences.
- *Hibou-Interface*: Web interface used by the operator to manage the system.
- *AI*: AI work and draft, notebooks for training, etc.
- *simulations*: Unity project to simulate PTZ camera motions.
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

*Link:* #link("https://jupyter.esiea.fr/")[JupyterLab on ESIEA Servers]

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

=== Zotero

Zotero is a reference management platform that helps us organize and cite our research sources efficiently. During the
project, we used it to store some of the research papers we read, and add notes on them. Each folder corresponds to a
specific topic, such as audio detection, or Sound Event Localisation and Detection (SELD). This way, we can easily find
the papers we based some of our work on, and share them with others if needed.

*Link:* #link("https://www.zotero.org/")[Zotero]

== Global system overview

#align(center)[
  #image("../resources/svg/HW_Chain_Schema.svg", width: 100%)
]

Our current architecture works as follows: The Yamaha Tio1608-D audio receiver gives power to the parabolic microphones
through the Phantom Power (+48V). The signal is amplified and then converted to digital by the internal Analog to
Digital Converter (ADC).

The digital data is then sent to the decision server by using the open AES67 protocol. The audio enters into a process
that tells if a drone has been detected, as explained earlier above. Once an angle has been estimated by the software
part, the decision server sends an HTTPS/POST request to the PTZ camera by using traditional network wires.

#pagebreak()

== Hardware

#columns(2, gutter: 20pt)[

  #conf(
    ref: "Yamaha-TIO1608",
    description: "Audio receiver",
    home_page_url: "https://fr.yamaha.com/fr/business/audio/products/interfaces/tio1608-d/",
    datasheet_url: "https://fr.yamaha.com/fr/download/files/2118127/",
    img_path: "../../resources/img/tio1608-d.webp",
  )[
    The Yamaha TIO1608 is a high-performance audio receiver featuring 16 XLR input channels. It supports the Dante
    protocol and provides integrated phantom power for connected microphones. The amplified audio signals are
    transmitted over the network using RTP/AES67 protocols (Dante).

    The device also includes additional processing capabilities such as a high-pass filter (HPF) and configurable audio
    gain, both of which can be controlled programmatically. While the receiver is originally managed by the #link(
      "https://fr.yamaha.com/fr/support/updates/r-remote-win.html",
    )[R-Remote] and Dante Controller software (available only on Windows), it has been fully adapted for Linux use
    within the scope of thisproject.

  ]

  #pad(top: 1em)[]

  #conf(
    ref: "Linux Computer",
    description: "Decision server",
    home_page_url: "https://www.dodotronic.com/product/hi-sound-mono-evo/",
    datasheet_url: "https://www.dodotronic.com/wp-content/uploads/2022/11/Parabolic_microphone_User_Guide-2.pdf",
    img_path: "../../resources/img/tux.png",
  )[
    The main computer responsible for collecting audio and video streams, as well as sending updated camera positions,
    is a standard Linux-based system. Its primary requirements are a network interface card (NIC) and sufficient
    computational resources for AI processing. Future testing is planned on a *Raspberry Pi* platform.
  ]

  #colbreak()

  #conf(
    ref: "Hi-Sound Mono",
    description: "Parabolic Microphone",
    home_page_url: "https://www.dodotronic.com/product/hi-sound-mono-evo/",
    datasheet_url: "https://www.dodotronic.com/wp-content/uploads/2022/11/Parabolic_microphone_User_Guide-2.pdf",
    img_path: "../../resources/img/Hi-Sound-MONO-EVO2.png",
  )[
    This parabolic microphone capture sounds with 4 high quality electred sensors, the signal is routed in a single mono
    mono XLR. It has audio frequency range from 100Hz to 20kHz. We are susing those microphones with a windscreen to
    reduce wind interferencies.
  ]

  #pad(top: 1em)[]

  #conf(
    ref: "DS-2DY9250IAX-A",
    description: "PTZ camera",
    home_page_url: "https://www.hikvision.com/my/products/IP-Products/PTZ-Cameras/Special-Series/DS-2DY9250IAX-A/",
    datasheet_url: "https://www.hikvision.com/content/dam/hikvision/products/S000000001/S000000002/S000000011/S000000013/OFR000059/M000005882/Data_Sheet/Datasheet-of-DS-2DY9250IAX-A-D_20190816.pdf",
    img_path: "../../resources/img/PTZ.png",
  )[
    The DS-2DY9250IAX-A is a high-performance PTZ camera capable of 50x optical zoom without any loss in image quality.
    It offers continuous 360° rotation and supports a variety of advanced image processing features, including Wide
    Dynamic Range (WDR) and optical defog.

    For low-light conditions, the camera is equipped with built-in illumination, allowing it to remain fully operational
    over distances of up to 1 km. It also supports the OVINF protocol, enabling control through an open and standardized
    interface. The camera transmits its output via Ethernet, facilitating easy network integration.
  ]
]


== Software

#box()[

  The very first day of the project, we established an overall design of the software, as we were thinking about the
  different components that would be needed to achieve the goals of the project. Deciding what would be the different
  parts of the software, and their overall interactions, helped us efficiently split the work between the different team
  members, and have a quick start. Here is the basic design that we came up with:

  #align(center)[
    #image("../resources/svg/SW_Chain_Schema.svg", width: 100%)
  ]
]

#box()[
  Time after time working on the project, different components emerged, and we decided to split the software into four
  main parts, each running in its own process, and communicating with each other through ZeroMQ IPC. The different parts
  are the following:

  #align(center)[
    #image("../resources/svg/SW_Modules_Schema.svg", width: 100%)
  ]
]

=== Main components

==== Audio

One block is dedicated to all the audio processing, from the acquisition to the detection and angle estimation. It runs
the AI inference, as well as some strategies to determine in which direction the drone(s) is/are located. This is then
sent through IPC to let the decision module perform the desired action.

==== Vision

Following the same logic as for the audio component, the vision block is responsible for all the video processing, from
the acquisition to the detection and angle. Its information is sent through IPC to the decision module, which can then
decide what to do with it. Once the audio component detects a drone in the area, the vision component can be used to get
more information about it, and saves the video for later inspections if needed.

==== Decision Making

The decision module is the core of the software, as it is responsible for taking the decisions based on the information
received from the audio and vision components. It also handles commands that the user requests through the client, so
that it can override some decisions if needed, or perform some actions on demand. For instance, the user can ask the
system to record the video even if the audio component did not detect any drone, or to move the camera to a specific
angle, etc.

==== Interface

The interface (client) component is a web server that provides a user interface to interact with the system. It allows
the user to see the status of the system, get real-time feedback on the detections and angles, and send commands to the
decision module.
