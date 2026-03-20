#requires ImageMagick
#!/bin/bash


## Use date as output file name
#_now=$(date +"%m_%d_%Y")
#_outFile="$_now.jpg"

# append _wc to input file name for output
filename=$(basename "$1")
extension="${filename##*.}"
filename="${filename%.*}"
outFile=$filename
outFile+="_wc."
outFile+=$extension

convert "$1" -morphology Convolve DoG:15,100,0 -negate -normalize -blur 1x1.2 -channel RBG -level 40%,90%,0.1 -quality 60 "$outFile"

#original
#convert $1 -morphology Convolve DoG:15,100,0 -negate -normalize -blur 0x1 -channel RBG -level 60%,91%,0.1 $2

#with resizing
#convert $1 -morphology Convolve DoG:15,100,0 -negate -normalize -blur 1x1.2 -channel RBG -level 40%,90%,0.1 -resize '2000x2000>' -quality 50 $2

#with compression
#convert $1 -morphology Convolve DoG:15,100,0 -negate -normalize -blur 1x1.2 -channel RBG -level 40%,90%,0.1 -quality 60 $2