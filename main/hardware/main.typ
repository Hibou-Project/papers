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
  )[#lorem(40)]

  #pad(top: 1em)[]

  #conf(
    ref: "DS-2DY9250IAX-A",
    description: "PTZ camera",
    home_page_url: "https://www.hikvision.com/my/products/IP-Products/PTZ-Cameras/Special-Series/DS-2DY9250IAX-A/",
    datasheet_url: "https://www.hikvision.com/content/dam/hikvision/products/S000000001/S000000002/S000000011/S000000013/OFR000059/M000005882/Data_Sheet/Datasheet-of-DS-2DY9250IAX-A-D_20190816.pdf",
    img_path: "../../resources/img/PTZ.png",
  )[#lorem(40)]

  #colbreak()

  #conf(
    ref: "Hi-Sound Mono",
    description: "Audio receiver",
    home_page_url: "https://www.dodotronic.com/product/hi-sound-mono-evo/",
    datasheet_url: "https://www.dodotronic.com/wp-content/uploads/2022/11/Parabolic_microphone_User_Guide-2.pdf",
    img_path: "../../resources/img/Hi-Sound-MONO-EVO2.png",
  )[#lorem(40)]

  #pad(top: 1em)[]

  #conf(
    ref: "Linux Computer",
    description: "Linux server",
    home_page_url: "https://www.dodotronic.com/product/hi-sound-mono-evo/",
    datasheet_url: "https://www.dodotronic.com/wp-content/uploads/2022/11/Parabolic_microphone_User_Guide-2.pdf",
    img_path: "../../resources/img/tux.png",
  )[#lorem(40)]

]
