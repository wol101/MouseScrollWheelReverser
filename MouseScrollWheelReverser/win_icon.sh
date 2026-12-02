#!/bin/sh
# uses imagemagick convert to generate all the required resolutions from a nice big square design (1024x1024 works well)
# note that 'mogrify -strip image.png' can be used to get rid of some of the load errors in Qt

convert images/app_icon.png -background none -define icon:auto-resize=256,64,48,40,32,24,16 icon_256x256.ico
