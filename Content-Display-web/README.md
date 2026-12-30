# Content Display (web player)

The same patch as `../Content-Display`, with everything on screen drawn by one
`[jit.gl.web]` page: videos, images, Coffee Hour text and the background. Reel
selection, folder pickers, RTMP/NDI, the control server and the
Content-Display-Control watchdog work as before.

Open `Content-Display-web.maxproj`. Max only opens a project whose folder has the
same name, so don't rename this folder. `externals` links to the original project's.

## How it fits together

- `patchers/webPlayer.maxpat`, `code/webPlayer.js`: pass on Max's controls and
  write the four folder paths to `/Users/Shared/Content Display/folders.json`.
- `../server/media.js` (part of the control server): scans those folders and
  writes `playlist.js` to the same place. **The control server must have run at
  least once**; after that the player reads the file from disk without it.
- `web/player.html`: plays the reels.

## Videos

Max's browser can't play H.264 or HEVC, so each video gets a VP9 copy (1080p30,
no sound, first 65 s) in `/Users/Shared/Content Display/cache`. Originals are only
read. A new video joins the reel when its copy is ready; the control page shows
progress. Copies follow a file's contents, not its name, so the daily shuffle
doesn't convert anything again. Copies unused for 30 days are removed.
Needs ffmpeg with libvpx (`brew install ffmpeg`).

## If the page stops

The page reports in every second while it is drawing and the reel is moving.
After 6 s of silence `webPlayer.js` rebuilds it, and again every 20 s. After 75 s
it stops the "Playback On" heartbeat, so Content-Display-Control restarts the app.

## If audio doesn't start

The RTMP stream needs Max's audio running, even though it is silent: without it,
VLC on the displays takes up to 40 s to open the stream. `code/audioKeeper.js`
checks every 5 s that audio is really running, and switches it off and on again
every 15 s until it is. If audio started late, it restarts the stream once.
Audio turned off by hand comes back on the same way.

## Display freeze checks

The lobby displays compare the picture once a minute and restart if it hasn't
changed twice running. So stills last 14-16 s at random, which keeps a loop from
lining up with the minute, and a reel with a single still drifts very slowly.
