#import "@preview/lilaq:0.6.0" as lq
#pagebreak()


#show table.cell.where(y: 0): strong
#set table(
  stroke: (x, y) => if y == 0 {
    (bottom: 0.7pt + black)
  },
)

= Drones Detection with Audio AI

Since the start of the project, it has only been considered the use of AI or ML to detect the presence of drones using
the microphone array. To this end, the previous teams gathered real-world audio data from shows to perform the training,
and a model had been produced. However, following the whole rework of the project, the previous model has been dropped,
and we looked at what could be done. It is important to note that the goal of this part of the project is not to
estimate the direction of the drone, but only to detect its presence.

== Dataset

The inherited dataset was collected during the previous project phase, and it consists of audio recordings from drone
shows. These audios required relabeling to be suitable for training a drone detection model. It is Pierre who performed
the relabeling process by listening to every audio recording. The quantity of data was however sparse compared to the
needs of a deeplearning model. In an attempt to address this issue, and without any very good other option, we decided
to use already existing datatsets of drone sounds.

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
more particular frequencies, but in a far higher spectre.
After looking at the microphones specifications, the response corresponds roughly to what we have, with a drop between
~8 and 17 kHz, and a spike going to 20 kHz. The output response analysis made by the manufacturer stops at 20 kHz. This
means that we may be able to discover some features with microphones with a larger range, as our analogic-numerical
converter can sample up to 96 kHz (144 kHz with proprietary protocols). Here is the the output analysis that has been
performed by the manufacturer:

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

=== Dataset sources

As previously stated, a part of the dataset was recorded during the different phases of the project. Here are the other
sources of data that we used:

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

#table(
  columns: (1.5fr, 0.5fr, 2fr),
  [Source], [Data labels], [Description],
  [UaVirBASE], [Drone], [Dataset for Sound Source Localisation of UAVs, with different distances, altitudes, amzimuth & orientations.],
  [NASA/small_uav_flyover_acoustics], [Drones], [Recordings of small UAV flyovers, with various drone types and flight conditions.],
  [geronimobasso/drone-audio-detection-sample], [Drone], [Dataset created solely for deep-learning based detection systems of drones.],
  [ahlab-drone-project/DroneAudioSet/drone-with-source], [Drone], [23.5 hours of drone audition in search & rescue, with various drones and environments.],
  [Deep Acoustic Learning on Unmanned Aerial Vehicles for Real-Time Human and Drone Detection, Scenario 1 and 2], [Drone], [Drone audios with],
  [AIRA UAS], [Drone, Non-drone], [Urban and operational settings sounds for drone detection.],
  [DroneDetectionThesis/Drone-detection-dataset], [Drone, Non-drone], [Audio clips for drone presence binary classification, based on real-world and possibly noisy environment data.],
  [yehiellevi/dataset-balanced-n-weighted-final], [Drone, Non-drone], [Includes varied drone flights and backgrounds sounds, each class well-balanced.],
  [agkphysics/AudioSet], [Non-drone], [Various environmental sounds, such as voice, music, and noises.],
  [FluidInference/musan], [Non-drone], [Large dataset of music, speech, and noise recordings, and other types of audio.],
)

All the datatsets that we have gathered are sampled at 16 kHz or more, which is a good thing. This does not represent a
problem, as from the data analysis we previously performed, we know that the frequencies of the drone sounds are mostly
below 8 kHz, and our microphones do not capture well the sound between ~8 kHz and 17 kHz. This means that we can safely
use these datasets, as they are sampled at a rate that allows us to capture the same frequencies as the ones we would
have with our microphones.

=== Dataset creation pipeline

Using the previously stated source, we generate a dataset. Every time the dataset is created, it uses a chinese name to
differenciate it from other types of datasets. The first one is called maotouying (猫头鹰, which means owl in chinese),
the second is datian (大天, which means big sky), the third is tingli (听力, which means hearing). The dataset creation
pipeline is as follows:

#align(center)[
  #image("../resources/svg/Audio_Dataset_Pipeline.svg", width: 100%)
]

The currently used dataset, tingli, contains 239,435 elements, roughly 88.8 GB of data. After the creation of the
dataset, a new one is created where the audios are splitted to 0.5 s clips. Afterwards, another one is created, but only
with the features used by the model (an MFCC in our case). The last step is the training of the model, which is
explained in the next section.

== Detection model

=== Model Definition

Some research has been performed to determine the existing models, with their strengths and weaknesses. The first model
we tried was a simple Convolutional Neural Network (CNN) trained on Mel-Frequency Cepstral Coefficients (MFCCs)
extracted from the audio clips. This model provided a basic, but small baseline for our drone detection task. The CNN
architecture lacks a temporal component, which is crucial for audio data, as it does not capture the sequential nature
of sound. As we are working on recognizing drone sounds, this part cannot be neglected. For this reason, we decided to
experiment with Convolutional Recurrent Neural Networks (CRNNs), which combine the spatial feature extraction
capabilities of CNNs with the temporal modeling capabilities of RNNs. This architecture is more suitable for our task,
as it can capture both the spectral and temporal characteristics of drone sounds, leading to improved detection
performance. The data that is fed into the neural network is always the MFCCs. This means we accurately control the
input, but it also means that the extracted features are limited to what MFCCs can capture, and the features we chose.
This can be an issue. Using an Audio Spectrogram Transformer (AST) model, which is a transformer-based architecture
designed for audio classification tasks, could potentially improve performance by learning more complex and abstract
representations of the audio data. However, AST models are computationally intensive and require large amounts of data
to train effectively. During our experiments, we found that while AST models were promising, the results were not.
Another experiment has been performed with EfficientNet. In the end, we sticked to a CRNN architecture.
We introduced differences in the model over time to tweak and see if we could improve its performance.

Here is a visual representation of the architecture of the model we ended up with:

#align(center)[
  #image("../resources/img/no_image.jpg", width: 100%)
]

=== Model training

The training of the model is described as follows:

#align(center)[
  #image("../resources/svg/Audio_Training_Pipeline.svg", width: 100%)
]

The model is trained for 30 epochs, and the model that performs the best is kept. 

To test the model, we use two different datasets. The first one is the test split, generated from the same sources as
the training dataset, but with different audio samples. The second one is a real test dataset, which contains audio
recordings made with our microphones, and which has not been used at all during the training phase. This second dataset
is crucial to evaluate the generalization capabilities of our model to real-world scenarios, and to ensure that it can
effectively detect drones in the conditions it will be deployed in.

=== Performance evaluation

For the performance evaluation, we use the accuracy metric on the data that has never been seen, not the test data from
the dataset, but a completely different one with audios that we gathered. We chose this methodology because we observed
high accuracy on the test split. We are aware of the fact that, in a way, it means fitting the model to the data that we
have recorded, but we also consider that compared to the data the model has seen before, it will not hurt the
generalization capabilities of the model, and it will be a good way to evaluate the performance of the model on
real-world data. Here is a confusion matrix of the model performance on the real test dataset:

#align(center)[
  #image("../resources/img/no_image.jpg", width: 100%)
]

We also performed outdoor tests (on the school grounds) with the overall system to see how it performs in real
conditions. False negatives were observed, but it has performed well from our perspective, detecting the drone at a
distance of up to 180 meters.
