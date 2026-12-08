module Mortar.Widget

import Data.Nat
import Data.Vect
import IdrisGL
import Mortar.Geometry
import Mortar.Theme

%default total

public export
record Widget where
  constructor MkWidget
  box : Box
  picture : Picture

public export
paint : Widget -> Picture
paint = picture

public export
group : List Widget -> Picture
group = Pictures . map paint

public export
panel : Color -> Box -> Widget
panel c b = MkWidget b (Rectangle (toRect b) c True)

public export
outline : Color -> Box -> Widget
outline c b = MkWidget b (Rectangle (toRect b) c False)

public export
disc : Color -> Box -> Widget
disc c b = MkWidget b (Circle (toCoordinate (centre b)) c True (cast (min b.w b.h `div` 2)))

public export
row : (gap : Nat) -> (b : Box) -> Vect n (Box -> Widget) -> List Widget
row gap b ws = go b.x ws
  where
    cellW : Nat
    cellW = (minus b.w (gap * minus (length ws) 1)) `div` length ws

    go : Nat -> Vect k (Box -> Widget) -> List Widget
    go _ [] = []
    go x (f :: rest) = f (MkBox x b.y cellW b.h) :: go (x + cellW + gap) rest
