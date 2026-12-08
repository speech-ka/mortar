module Mortar

import public IdrisGL
import public IdrisGL.Color

public export
record Window where
  constructor MkWindow
  title : String
  bounds : Rect

public export
run : Window -> Color -> Picture -> IO ()
run w = display (InWindow w.title w.bounds)
