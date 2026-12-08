module Main

import Mortar

scene : Picture
scene = Circle (MkCoor 320 240) red True 50

main : IO ()
main = run (MkWindow "Brick" (MkRect 0 0 640 480)) (MkRGB 20 20 40) scene
