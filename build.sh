#!/bin/bash
mkdir -p dsaver.saver/Contents/MacOS
clang++ -bundle -fobjc-arc -O3 -framework ScreenSaver -framework AppKit -framework Foundation dsaver.mm -o dsaver.saver/Contents/MacOS/dsaver
if [ $? -eq 0 ]; then
    echo "built project"
    mkdir -p "$HOME/Library/Screen Savers"
    rm -rf "$HOME/Library/Screen Savers/dsaver.saver"
    cp -r dsaver.saver "$HOME/Library/Screen Savers/"
    echo "installed to ~/Library/Screen Savers/"
else
    echo "build failed"
fi
