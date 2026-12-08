module Mortar.Geometry

import Data.Nat
import IdrisGL

%default total

public export
record Point where
  constructor MkPoint
  x, y : Nat

public export
record Box where
  constructor MkBox
  x, y, w, h : Nat

public export
toRect : Box -> Rect
toRect b = MkRect (cast b.x) (cast b.y) (cast b.w) (cast b.h)

public export
toCoordinate : Point -> Coordinate
toCoordinate p = MkCoor (cast p.x) (cast p.y)

public export
centre : Box -> Point
centre b = MkPoint (b.x + b.w `div` 2) (b.y + b.h `div` 2)

public export
inset : Nat -> Box -> Box
inset n b = MkBox (b.x + n) (b.y + n) (minus b.w (2 * n)) (minus b.h (2 * n))
