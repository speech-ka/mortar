module Mortar.Canvas

import IdrisGL
import IdrisGL.SDL.SDL_event
import IdrisGL.SDL.SDL_render
import IdrisGL.SDL.SDL_video
import Mortar.Theme

public export
data Canvas : Type where
  MkCanvas : (background : Color) -> (win : Win) -> (renderer : Renderer) -> Canvas

export
runCanvas : (window : Display) -> (theme : Theme) -> (action : (1 _ : Canvas) -> IO ()) -> IO ()
runCanvas window theme action = do
  win <- createWin window
  ren <- createRenderer win
  action (MkCanvas theme.background win ren)
  this <- newEve
  waitQuit this
  freeEve this
  freeRender ren
  closeWin win
  where
    waitQuit : Event -> IO ()
    waitQuit e = case eveType e of
                      E_QUIT => pure ()
                      _      => waitQuit e

export
present : (1 _ : Canvas) -> Picture -> IO ()
present (MkCanvas background win ren) picture = do
  setRenderDrawColor ren background
  renderClear ren
  loadPicture picture ren win
  renderPresent ren
