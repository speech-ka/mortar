module Mortar.Theme

import IdrisGL

%default total

public export
record Theme where
  constructor MkTheme
  background : Color
  surface : Color
  accent : Color

public export
dark : Theme
dark = MkTheme (MkRGB 22 24 34) (MkRGB 45 50 68) (MkRGB 255 150 40)
