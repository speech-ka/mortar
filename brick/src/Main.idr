module Main

import Data.Vect
import Mortar

theme : Theme
theme = dark

scene : Picture
scene =
  Pictures
    [ paint (panel theme.surface (MkBox 40 40 720 420))
    , paint (outline theme.accent (inset 16 (MkBox 40 40 720 420)))
    , paint (panel theme.accent (MkBox 72 72 200 96))
    , group (row 24 (MkBox 72 216 640 140)
        (the (Vect 3 (Box -> Widget))
          [ panel theme.surface
          , panel theme.accent
          , outline theme.accent
          ]))
    , paint (disc theme.accent (MkBox 600 380 120 120))
    ]

main : IO ()
main = runCanvas (InWindow "Brick" (MkRect 0 0 800 500)) theme
         (\canvas => present canvas scene)
