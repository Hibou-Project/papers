#import "@preview/lilaq:0.6.0" as lq
#pagebreak()

= Future work

The project has made some great advancements, but there are still parts that need work, due to time constraints, late
discoveries or purely due to choices made from us. These span accross the whole project and their purpose is essentially
to enhance it.

== Audio

Most of the work concerning the audio acquisition has been done, but there is still a lot to do on the AI/ML, and
processing parts. The most notable work that is left to do is enhancing the angle estimation algorithm. To do so, we
firmly believe that the training of an AI/ML model dedicated to this task will be the best solution. We did not find
many datasets dedicated to this task dedicated to drones. Data collection can be done using GPS data and other elements
present on the drone. Research on the smoothing and angle aberrations also needs further work, as the current algorithms
are not perfect and can be improved. The sources segmentation needs to be worked on, as we currently consider that at
most only one source is present at all times, which can also mean that the algorithms' inputs are noisy and incosistent.
Concerning the audio training dataset, we believe that adding sounds of motors such as cars, or mower to lessen the
false positives on cyclic motor sounds.

== Video


== Decision

For now, the decision making is simple, we use the one audio source as target, and nothing more. What can be done in the
future is that if we have let's say an point set (with particle filter or anything else), we can use the video to
enhance the decision making and go to the nearest point first. The decision making system needs to see work done for the
data fusion part and make it more reliable.

== Interface

The web client has been created during the last week of the project, and features the core needs to visualise and use
the project from an operator stand point. Improving the UI and its features, such as adding settings should be done in
the future.

== Hardware

Considering that the parabolas generate reverberations, it makes the audio detection harder and less accurate. Even if
we decide to use an AI/ML model to enhance the angle estimation, the reverberations will still be present and will make
the training of the model harder. To avoid this problem, research for using a different type of reflector must be done.
A solution could be to even simply use a hard material instead of the current plastic one.
