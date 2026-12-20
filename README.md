# 2026-godot-2-card-trainer
This was an archived project from my Desktop folder, which was done around May 2026. Images of various File Explorer windows were added for historical accuracy under archive-time-notes.

It is similar to my original python 2-card trainer but made in Godot. My original plan was to quickly get an Android app ready and test its performance on an old tablet. As an experiment to see how AI coding works, I used Microsoft Copilot to research nodes, features, and functions within Godot to recreate some of the original 2-card trainer's functions.

# Versions of the App

The main version, which is in 4k, can be found in the "godot project" folder, along with "godot project 1080p" which has the 1080p version which can be more convenient on smaller screens. The 1080p version also works for lower-spec devices, performing well enough to run on my old Lenovo TB-X606F tablet. A third version is included for even lower-spec devices, but has noticeably worse graphical quality and runs at a resolution of around 792x482. (it was the original version of the app)

(note: currently uploading the 1080p and low-spec versions. they will be up soon, but will be uploaded in parts.)

# Running/Building the App

You will need Godot downloaded to either run it directly from the editor or build the app. Given GitHub file size constraints, I cannot upload the binaries, at least not through my current method of uploading my projects through the browser. You can either run the project directly through the Godot engine or use it to build the apps.

You can get ready to build an app on Windows by downloading the required files from https://godotengine.org/download/windows/. These are Godot itself, which should have a prominent button on that webpage, and the Export templates, which can be found in the "All downloads" section.
-  Building an Android app needs extra installs, namely the JDK and Android SDK, which are covered in the instructions from https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html and need to be pointed to within Godot's project settings.

# Motivations for porting the 2-card trainer to Godot

I originally wanted an Android app because my old Tkinter-based 2-card trainer could only run on a computer, and even if I managed to run it on Android through something like PyDroid, it would need a keyboard for the interface to work. It would be more convenient and portable to have it on an Android device, but since it was mainly for personal use I just wanted to quickly export it to an apk file for my personal devices.

In an early testing stage, I was able to follow Godot documentation to make an Android app that ran on my phone. It just spun an image around at varying speeds using a slider to change the spinning speed, but it was enough to make sure the export worked. From there, I knew that I could focus on making it run correctly within the Godot editor without worrying about whether it would transfer to Android properly.

# Differences compared to the original Tkinter application

This version of the app shuffles a deck of cards as normal, which means that pairs of cards containing the same card twice (such as Ace of Spades + Ace of Spades) will not appear. The original Tkinter app randomized card pairs to allow users of 2-card systems to practice using their selected associations for these pairs more effectively.

There was also a csv file tracking card pairs that were recalled correctly in the original Tkinter app. At the time of making the project, I did not know how to implement persistent data in Godot, which would be needed for something like this or even something relatively simple like a log of personal best memo times and recall scores, so this was not implemented.

# Card image credits

Credit to Byron Knoll for creating the card images used in this project.

The original post can be found here: https://byronknoll.blogspot.com/2011/03/vector-playing-cards.html
- The Google Code project linked in the post can be found here: https://code.google.com/archive/p/vector-playing-cards/

The icon was created in Inkscape and used parts of the original playing card svg files.
