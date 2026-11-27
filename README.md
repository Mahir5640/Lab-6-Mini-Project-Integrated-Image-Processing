# Lab 6 — Mini Project: Integrated Image Processing

**Mahir Foysol Chowdhury**  
Mathematical Algorithms (DSP) — Image Processing Labs

## Problem and input image

I selected a photo of **[describe the object and background]**.
The goal was to make the object's outline easier to detect by reducing
isolated noise and improving grayscale contrast. I also used a
frequency-domain filter to see how removing high frequencies changes
fine details and edges.

## How to run

Open `lab6_image_pipeline.m` in MATLAB with Image Processing Toolbox,
click Run, and select a JPEG or PNG photo. The script saves its figures
in the `screenshots` folder.

## 1. Grayscale conversion, noise reduction, and enhancement

I converted the photo to grayscale and expressed pixel intensities
on a scale from 0 to 1. The 3×3 median filter replaces each pixel with
the median of its neighborhood. This nonlinear spatial operation
reduces isolated bright or dark pixels.

Next, I stretched the intensity range from 0.2–0.8 to 0–1. This
pointwise operation increases contrast within that range. Values below
and above the range map to black and white, respectively.

![Original, median-filtered, and enhanced images](screenshots/01-preprocessing.png)

## 2. Edge detection

I applied Canny to the original and preprocessed images using the
same threshold settings of 0.10 and 0.25. Canny detects sharp
intensity changes by estimating gradients. It thins edge responses
and uses two thresholds to retain weak edges connected to strong ones.

**Observation:** [Name one part of the object and describe how its
outline changed between the two edge maps. For example, did the
outline become more continuous, or did extra background edges appear?]

![Canny edges before and after preprocessing](screenshots/02-edge-comparison.png)

## 3. Frequency-domain filtering

I used the 2-D FFT to convert the enhanced image to spatial
frequencies. After centering the spectrum with `fftshift`, I multiplied
it by a circular mask that keeps frequencies within 60 bins of the
center. The inverse FFT reconstructed the low-pass image. Removing
high frequencies smooths fine texture and sharp transitions.

![Centered FFT, low-pass mask, and reconstructed image](screenshots/03-frequency-filtering.png)

## 4. Limitations and improvements

The median filter can remove small details along with isolated noise.
The fixed contrast limits can clip bright or dark detail, depending on
the photo's lighting. Choosing the contrast limits from the image
histogram could make the enhancement more suitable for different photos.

Canny can detect background texture as well as the object outline.
If the background produces too many edges, I could test different
threshold values or crop the image to the area around the object.

The ideal low-pass mask has a sharp cutoff that can produce ringing
near strong edges. A Gaussian frequency mask would give a smoother
transition. The cutoff is measured in frequency bins, so I would
recheck it when using a photo of a different size.
