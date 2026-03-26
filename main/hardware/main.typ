#import "template.typ": conf

#pagebreak()

= Hardware Inventory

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
    transmitted over the network using RTP/AES67 protocols.

    The device also includes additional processing capabilities such as a high-pass filter (HPF) and configurable audio
    gain, both of which can be controlled programmatically. While the receiver is originally managed by the R-Remote and
    Dante Controller software (available only on Windows), it has been fully adapted for Linux use within the scope of
    thisproject.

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
    computational resources for AI processing. Future testing is planned on a **Raspberry Pi** platform.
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
    The DS-2DY9250IAX-A is a high-performance PTZ camera capable of **50× optical zoom** without any loss in image
    quality. It offers **continuous 360° rotation** and supports a variety of advanced image processing features,
    including **Wide Dynamic Range (WDR)** and **optical defog**.

    For low-light conditions, the camera is equipped with built-in **illumination**, allowing it to remain fully
    operational over distances of up to **1 km**. It also supports the **OVINF protocol**, enabling control through an
    open and standardized interface. The camera transmits its output via **Ethernet**, facilitating easy network
    integration.

  ]

]
