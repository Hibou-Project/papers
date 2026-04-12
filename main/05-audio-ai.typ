#import "@preview/lilaq:0.6.0" as lq
#import "components/matrix.typ": matrix_conf
#pagebreak()


#show table.cell.where(y: 0): strong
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


= Drones Detection with Audio AI

Since the start of the project, we have only considered the use of AI or ML to detect the presence of drones with the
microphone array. To this end, the previous teams gathered real-world audio data from shows to perform the training, and
a model had been produced. However, following the whole rework of the project, the previous model has been dropped, and
we looked at what could be done. It is important to note that the goal of this part of the project is not to estimate
the direction of the drone, but only to detect its presence.

== Dataset

=== Data analysis

It is important to analyse the available data to understand its characteristics, and to determine the best way to use it
for training our model. Here is a frequency analysis of the audio data that we have collected, using the microphones we
have. The frequencies extraction has been performed using the Fast Fourier Transform (FFT) algorithm. The sampling rate
used here is not the maximum one (96 kHz), but 48 kHz, and the recordings were performed outdoors, with three different
models of drones, at different distances, and with different orientations, stationary and moving over time. The results
are as follows:

#align(center)[
  #image("../resources/img/Audio_Data_Frequency_Analysis.png", width: 100%)
]

Here, we can see that the frequencies start to drop at 8 kHz. To explain this drop, we have two options. 1., the
microphones do not capture well the frequencies above 8 kHz, or 2., the sampling rate of 48 kHz did not capture enough
data points, but theoretically, with 48 kHz, we should have reliable data up to 24 kHz, so this option is unlikely.
Another observation that can be made is that there is a spike at 21-24 kHz. We have been informed that drones can emit
more particular frequencies, but in a far higher spectre. After looking at the microphones specifications, the response
corresponds roughly to what we have, with a drop between ~8 and 17 kHz, and a spike going to 20 kHz. The output response
analysis made by the manufacturer stops at 20 kHz. This means that we may be able to discover some features with
microphones with a larger range, as our analogic-numerical converter can sample up to 96 kHz (144 kHz with proprietary
protocol). Here is the the output analysis that has been performed by the manufacturer:

#align(center)[
  #image("../resources/img/AOM-5024L-HD-R_Output_Response.png", width: 70%)
]

It has been proposed to us many times to select key frequencies to perform the detection, may it be with the use of
AI/ML models, or without. The idea can be seen as a good one at first, but raises an issue that do not fit in our use
case. The problem is that the frequencies of the drone sounds are not fixed, and can vary depending on the type of
drone, its distance, its orientation, etc. This means that if we select key frequencies, we might miss some of the
features, and the model may also miss some of it. Secondly, the goal is not to detect a specific drone, but to detect
the presence of any drone. This means that we need to be able to capture a wide variety of features, and not only the
ones that are in a specific frequency range. For these reasons, we decided to use the whole spectrum of frequencies
available. Although we want to keep every frequency that we have, it does not mean that we get to use all of them.
Another reason to just keep the data as is, are the review papers. We read through many review papers on drone detection
with audio, and the overall conclusion from them is that the most representative frequencies of the drone sounds are
between 0 and 8 kHz, which is what we have with our microphones. These papers can be found on Zotero, in the "Gammes de
fréquences" directory.

Even if we recorded many audios, it is not sufficient to train a deep learning model. This means that we need to gather
more data, so we need to use datasets of drone sounds made from other people.

=== Our Dataset

We started by gathering previously recorded data, but it was not sufficient, so we looked for some other datasets on the
internet. We found several datasets of drone sounds. Some of them were recorded in real-world conditions, differents
environments, orientations, etc. We built multiple datasets, from ten thousands to millions of audio clips, with
different types of drones, and different environments.

We also recorded data ourselves with the parabolic microphones to add it in the training and build a specific test
dataset with it. This is crucial to evaluate the performance of the model on real-world data, and to ensure that it can
effectively detect drones in the conditions it will be deployed in.

=== Dataset sources

Here are the other sources of data that we used:

#table(
  columns: (1.5fr, 0.5fr, 2fr),
  [Source], [Data labels], [Description],
  [UaVirBASE],
  [Drone],
  [Dataset for Sound Source Localisation of UAVs, with different distances, altitudes, angles & orientations.],

  [NASA/small_uav_flyover_acoustics],
  [Drones],
  [Recordings of small UAV flyovers, with various drone types and flight conditions.],

  [geronimobasso/drone-audio-detection-sample],
  [Drone],
  [Dataset created solely for deep-learning-based detection systems of drones.],

  [ahlab-drone-project/DroneAudioSet/drone-with-source],
  [Drone],
  [23.5 hours of drone audition in search & rescue, with various drones and environments.],

  [Deep Acoustic Learning on Unmanned Aerial Vehicles for Real-Time Human and Drone Detection, Scenario 1 and 2],
  [Drone],
  [Drone audios clips. Scenario 1 is for human/non-human classification, and scenario 2 is for drone type
    classification.],

  [AIRA UAS], [Drone, Non-drone], [Urban and operational settings sounds for drone detection.],
  [DroneDetectionThesis/Drone-detection-dataset],
  [Drone, Non-drone],
  [Audio clips for drone presence binary classification, based on real-world and possibly noisy environment data.],

  [yehiellevi/dataset-balanced-n-weighted-final],
  [Drone, Non-drone],
  [Includes various drone flights and backgrounds sounds, each class well-balanced.],

  [agkphysics/AudioSet], [Non-drone], [Various environmental sounds, such as voice, music, and noises.],
  [FluidInference/musan], [Non-drone], [Large dataset of music, speech, noise recordings, and other types of audio.],
)

All the datatsets that we have gathered are sampled at 16 kHz or more, which is a good thing. This does not represent a
problem, as from the data analysis we previously performed, we know that the frequencies of the drone sounds are mostly
below 8 kHz, and our microphones do not capture well the sound between ~8 kHz and 17 kHz. This means that we can safely
use these datasets, as they are sampled at a rate that allows us to capture the same frequencies as the ones we would
have with our microphones.

#box()[

  === Dataset creation pipeline

  Using the previously stated source, we generate a dataset. Every time the dataset is created, it uses a chinese name
  to differentiate it from other types of datasets. The first one is called maotouying (猫头鹰, which means owl in
  chinese), the second is datian (大天, which means big sky), the third is tingli (听力, which means hearing). The
  dataset creation pipeline is as follows:

  #align(center)[
    #image("../resources/svg/Audio_Dataset_Pipeline.svg", width: 100%)
  ]
]

The last created dataset, tingli, contains 239,435 elements, roughly 88.8 GB of data. After the creation of the dataset,
a new one is created where the audios are splitted to 0.5 s clips, labels are balanced or not and augmented.

As we said, we transform the raw audios into spectograms, mel spectograms or MFCCs, which are more suitable for the
training of the model. This is a common practice in audio processing, as it allows us to capture the spectral and
temporal characteristics of the audio data, which are crucial for the detection of drones.

== Detection model

=== Model Definition

Some research has been performed to determine the existing models, with their strengths and weaknesses. The first model
we tried was a simple Convolutional Neural Network (CNN) trained on Mel-Frequency Cepstral Coefficients (MFCCs)
extracted from the audio clips. This model provided a basic, but small baseline for our drone detection task. The CNN
architecture lacks a temporal component, which is crucial for audio data, as it does not capture the sequential nature
of sound. As we are working on recognizing drone sounds, this part cannot be neglected. For this reason, we decided to
experiment with Convolutional Recurrent Neural Networks (CRNNs), which combine the spatial feature extraction
capabilities of CNNs with the temporal modeling capabilities of RNNs. After that we experimented with a ResNet (Residual
Network) architecture, which is a type of CNN that uses skip connections to allow for deeper networks without the
vanishing gradient problem. This model performed the most on the benchmark dataset, but it generated too many false
positives in real-world conditions.

Finally, we decided to train a pre-trained Vision Transformer (ViT) on the spectrograms of the audio clips. The ViT is a
transformer-based architecture that has shown great performance in image classification tasks.

The ResNet model is smaller, faster to train and is better to detect a drone, but generates too many false positives. On
the other hand, the ViT is larger, slower to train, but generates less false positives. For the moment we decided to go
with the ViT for demonstration purposes, but we are still looking at ways to improve the performance of the ResNet, as
it is a more efficient model and could be more suitable for deployment on edge devices.

#box()[

  Here is a visual representation of the architecture of the ViT model we ended up with:

  #align(center)[
    #image("../resources/svg/ViT_Model.svg", width: 100%)
  ]
]

#box()[

  Here is a visual representation of the architecture of the ResNet model we ended up with:

  #align(center)[
    #image("../resources/svg/ResNet_Model.svg", width: 100%)
  ]
]

=== Model training

#box()[

  The training of the model is described as follows:

  #align(center)[
    #image("../resources/svg/Audio_Training_Pipeline.svg", width: 100%)
  ]
]

The ResNet model is trained for 15 epochs, and the model that performs the best is kept.

To test the model, we use two different datasets. The first one is the test split, generated from the same sources as
the training dataset, but with different audio samples. The second one is a real-data test dataset, which contains audio
recordings made with our microphones, and which has not been used at all during the training phase. This second dataset
is crucial to evaluate the generalization capabilities of our model to real-world scenarios, and to ensure that it can
effectively detect drones in the conditions it will be deployed in.

#box()[

  === Performance evaluation

  For the performance evaluation, we use the accuracy metric and the F1-score on the data that has never been seen, not
  the test data from the dataset, but a completely different one with audios that we gathered. We chose this methodology
  because we observed high accuracy on the test split. We are aware of the fact that, in a way, it means fitting the
  model to the data that we have recorded, but we also consider that compared to the data the model has seen before, it
  will not hurt the generalization capabilities of the model, and it will be a good way to evaluate the performance of
  the model on real-world data.
  // Here some confusion matrices of the model performance on multiple real-data test
  // datasets:

  // #grid(
  //   align: center,
  //   columns: (1fr, 1fr),
  //   gutter: 20pt,
  //   matrix_conf(title: "Audios from parabole, split 2", values: (0.19, 0.12, 0, 0.69)),
  //   matrix_conf(title: "Audios from parabole 3", values: (0.19, 0, 0.39, 0.43)),

  //   matrix_conf(title: "Audios from parabole 5", values: (0.92, 0, 0.08, 0)),
  //   matrix_conf(title: "Audios from parabole 6", values: (0.66, 0, 0.20, 0.13)),
  // )
]

We also performed outdoor tests (on the school grounds) with the overall system to see how it performs in real
conditions. False negatives were observed, but it has performed well from our perspective, detecting the drone at a
distance of up to 115 meters.
