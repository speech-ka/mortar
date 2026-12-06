module Main

import IdrisGL
import IdrisGL.Color

orange : Color
orange = MkRGB 255 140 0

purple : Color
purple = MkRGB 160 32 240

scene : Picture
scene =
  Pictures
    [ 
      Circle (MkCoor 100 100) red True 50

    , Rectangle (MkRect 220 60 140 90) blue True

    , Trigon (MkCoor 420 50) (MkCoor 500 180) (MkCoor 340 180) green True

    , Ellipse (MkCoor 550 300) 80 40 orange True

    , Polygon
        [ MkCoor 150 280
        , MkCoor 210 320
        , MkCoor 190 390
        , MkCoor 110 390
        , MkCoor 90 320
        ]
        purple True

    , Line (MkCoor 300 250) (MkCoor 500 250) yellow

    , ThickLine (MkCoor 300 400) (MkCoor 550 400) cyan 6
    ]

main : IO ()
main =
  display
    (InWindow "IdrisGL Shape Showcase" (MkRect 0 0 640 480))
    (MkRGB 20 20 40)
    scene
