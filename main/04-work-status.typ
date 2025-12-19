#import "@preview/hei-synd-report:0.1.1": *
#import "/metadata.typ": *
#import "work/template.typ": work
#show link: underline
#pagebreak()


= Work Status

This section shows the work that has been achieved or is in progress since the beginning of the year.
- "#text(fill: green, weight: "bold")[Done]" means that the feature has been developed/added successfully and only minor
  changes could occur.
- "#text(fill: purple, weight: "bold")[Improving]" means that the feature is functional but is being improved for better
  performance or reliability.
- "#text(fill: orange, weight: "bold")[WIP]", Work in Progress, means the feature is under heavy development before a
  working version is available.

In the table below, we list the main tasks that have been worked on since the beginning of the project. Important tasks
are described in more details below the table.

#set table(
  stroke: 0.1em,
  gutter: 0em,
  fill: (x, y) => if x == 0 or y == 0 { white },
  inset: (right: 1.5em),
)

#show table.cell: it => {
  if it.x < 2 and it.y == 0 {
    strong(it)
  } else if it.body == [] {
    // Replace empty cells with 'N/A'
    pad(..it.inset)[_N/A_]
  } else {
    it
  }
}

#let done = table.cell(
  fill: green.lighten(60%),
)[Done]
#let wip = table.cell(
  fill: orange.lighten(60%),
)[WIP]
#let improving = table.cell(
  fill: purple.lighten(60%),
)[Improving]
#let later = table.cell(
  fill: red.lighten(60%),
)[Later]

#table(
  columns: (3fr, 1fr),
  [Task], [Status],
  [Writing documentation: #link("https://pst4hibou.github.io/documentation/")[Hibou-Documentation] ], improving,
  [Base Software], improving,
  [Integration of AVIO-I2 Dante ADC], done,
  [Integration of Hasseb ADC], done,
  [Integration of Hikvision PTZ camera API], done,
  [Audio Capture over ethernet with GStreamer], done,
  [AI Acoustic Drone Recognition], improving,
  [AI Vision Drone Recognition], improving,
  [Drone tracking by camera], wip,
  [Dataset for computer vision], improving,
  [Dataset for audio detection], improving,
)



#v(2em)

#show: work.with(
  title: "Base Software",
  description: "The repository \"Hibou-Server\" contains the main codebase for the project.
We developed a flexible and modular architecture in Python to easily integrate new features in the future.
  - Dante ADC auto-discovery through the local network.
  - Audio Pipeline with GStreamer for audio capture over network and processing.
  - AI Audio inference using the trained models for drone acoustic detection.
  - AI Vision inference using the trained models for drone visual detection.
  - PTZ Camera control and drone tracking.
  - Added a doctor to debug the system when something is not working as expected.
  ",
  status: "improving",
)

#show: work.with(
  title: "Acoustic AI Drone Detection",
  description: "The repository \"AI\" contains all the work related to AI model training and dataset preparation.
During several weeks, we developed custom machine learning models to detect drones based on their acoustic signatures using different architectures. Here is a list of architectures we worked on (not exhaustive):
 - Simple Convolutional Neural Networks (CNNs)
   We struggled to improve generalization.
 - Simple Recurrent Neural Networks (RNNs)
   Same as CNNs, we struggled to improve generalization.
 - Hybrid models combining CNNs and RNNs (CRNNs)
   Achieved better results than standalone CNNs or RNNs, but still faced challenges with overfitting
   and generalization.
 - Audio Spectogram Transformers (AST)
   Showed promising results with better generalization capabilities, but require significant
   computational resources for training, and inference duration is higher than CNNs/RNNs/CRNNs.
 - RESNET-based models
   Achieved the best performance among the architectures we tested, with good generalization to
   unseen data.

To develop our deep learning models, we use the framework PyTorch along with libraries such as
- Torchaudio and librosa for audio processing,
- Transformers from Hugging Face for leveraging pre-trained models, or AST
- datasets from Hugging Face for dataset management.
- pandas, numpy, seaborn, matplotlib, scikit-learn metrics for data analysis and visualization.

For training and experimentation, we either use our computer with an NVIDIA RTX 4070 mobile GPU or the JupyterLab hosted on ESIEA servers equipped with 2 or 4 A10 GPUs, 64 GB of RAM and 32 vCPUs by session. We would like to thanks our school ESIEA for providing us this great resource.

Before training, we needed huge, cleared, well-labeled and balanced datasets. We aggregated audio recordings from various sources, including:
- Public Drone datasets from open sources like Kaggle, Hugging Face, etc.
- \"Other\" sounds from public datasets like ESC-50, UrbanSound8K, etc.
- Our own recordings made with our microphones and drones outside and inside.
We then preprocessed the audio data by:
- Resampling all audio files to a common sample rate (e.g., 16 kHz).
- Normalizing audio levels to ensure consistency across recordings.
- Segmenting audio files into fixed-length clips (e.g., 0.5 seconds) for training
- Generating spectrograms or Mel-frequency cepstral coefficients (MFCCs) as input features for the models.

Some datasets contain raw audio chunks, others contains spectograms/mel-spectograms. We also used data augmentation techniques to increase dataset diversity, such as adding background noise, pitch shifting, and time stretching, noise injection, time shifting, etc.
We preprocess on the-fly for quicker experiments, or precompute spectograms/mel-spectograms for faster training.

To evaluate model performance, we split the dataset into training, validation, and test sets, ensuring a balanced representation of drone and non-drone samples in each set. We used metrics such as accuracy, precision, recall, F1-score, and confusion matrices to assess model performance and identify areas for improvement.
Evaluating models on unseen data is crucial to ensure they generalize well to real-world scenarios, so we created 3 datasets containing totally differents audio samples for testing only, coming from different sources than the training/validation datasets.
- Drone TEST 1 (Contains drone and other sounds)
- Drone TEST 2 (Contains drone sounds only)
- Drone TEST 3 (Contains drone sounds only from our microphones)
We urgently plan to improve our real tests dataset with more recordings made with our microphones of drone/non-drone sounds.
",
  status: "improving",
)


#show: work.with(
  title: "Vision AI Drone Detection",
  description: "The repository \"AI-Vision\" also contains the work related to the drone visual detection.
For the first version, we are using YoloV11 pre-trained models, fine-tuned on a custom dataset of drone images.
We collected images from various sources, including:
- Public drone image datasets from open sources like Kaggle, Hugging Face, GitHub, etc.

The dataset, being badly labeled, we used SAM3 from Meta AI to auto-label images and correct bounding boxes.
For finetuning, we used the Ultralytics YOLOv11 framework, which provides an easy-to-use library to train and run inference.
  ",
  status: "wip",
)


#show: work.with(
  title: "Drone Tracking by Camera",
  description: "The PTZ camera is controlled using the Hikvision API. Once a drone is detected by either the acoustic or visual AI models, the system calculates the drone's position and sends commands to the PTZ camera to point towards the detected drone. The camera then tracks the drone in real-time, providing live video feedback to the user.
This feature is currently under heavy development. We worked on a simple PID tracking for a first PoC.
  ",
  status: "wip",
)
