#import "template.typ": conf
#pagebreak()

= Project Member
#show: conf.with(
  name: "Adrien DERACHE",
  short_description: "Student at ESIEA loving open-source world. Ronchonchon n: 0.",
  email: "aderache@et.esiea.fr",
  img_path: "../../resources/img/members/adrien.png",
)

Listed below are my contributions to the Hibou-Project from September to December 2025:

*As team leader*
- Hold daily and weekly meetings in our daily AGILE workflow.
- I wrote the weekly reports.
- I paid for the cans and brought coffee to everyone.
- I wrote the shopping sheet.

*Documentation*
- I wrote documentation parts to explain how to compile the software.
- How to integrate new audio devices.
- Explain the purpose of each env variable.
- Research of the best audio architecture for our use case.

*Programation*
- Wrote server code base with flexible patterns for easy new feature integration in the future.
- Integration of the PTZ camera.
- Set up the WanDB env for better AI model comparison.
- Working on computer vision and PTZ drone tracking.
- Prepare the dataset for AI training for the computer vision.
- Integration of SAM3 for auto-labeling images for the dataset.
- Reverse of the Dante protocol to avoid Dante Controller software.
- Write a debug environment to help find bugs quickly.
- Add auto ADC devices discovery through the local network.

*Structure*
- Build a platform for the PTZ and the audio receiver.
- Cable management to have a clean installation.
- Add the Guignol for better drone tracking in a debug environment.
- Make the different FPV drones work again for real tests.
