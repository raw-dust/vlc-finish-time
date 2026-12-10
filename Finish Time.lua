-- SPDX-License-Identifier: GPL-2.0-or-later

-- When will this be over?
-- Simple extension which displays the time when the current media will be finished playing,
-- at the current playback speed, and how long that is from now.

-- Extension description
function descriptor()
  return { title = "Finish Time" ;
           version = "2.0" ;
           author = "Rajesh Verma" ;
           url = 'http://www.rawdust.com/';
           shortdesc = "Finish Time" ;
           description = "Displays the time when the current media will be finished playing" ;
           capabilities = { }
         }
end

-- Playback speed of the current media (1.0 = normal).
-- VLC 3.x: "rate" is an undocumented variable on the input object.
-- VLC 4:   player.get_rate() is documented.
-- Returns the rate and whether it was actually read from VLC.
local function get_rate(input)
  local rate
  if vlc.player and vlc.player.get_rate then
    rate = vlc.player.get_rate()
  elseif input then
    rate = vlc.var.get(input, "rate")
  end
  if type(rate) ~= "number" or rate <= 0 then
    return 1, false
  end
  return rate, true
end

-- seconds -> h:mm:ss
local function hms(seconds)
  seconds = math.floor(seconds + 0.5)
  return string.format("%d:%02d:%02d", math.floor(seconds / 3600),
                       math.floor((seconds % 3600) / 60), seconds % 60)
end

-- clock time that is `seconds` from now, in the system's locale format
-- (12 or 24 hour, AM/PM text, etc.)
local function clock_in(seconds)
  os.setlocale("", "time")
  return os.date("%X", os.time() + math.floor(seconds + 0.5))
end

-- Activation hook
function activate()
  local input = vlc.object.input()
  local item = vlc.input.item()
  if not input or not item then
    vlc.osd.message(" No media is playing", channel1, top, 5000000)
    vlc.deactivate()
    return
  end

  -- total time in seconds, and how far through we are (0 to 1).
  -- The "time" variable is in microseconds on VLC 3, so use position instead,
  -- which doesn't depend on units.
  local duration = item:duration()
  local position = vlc.var.get(input, "position") or 0
  local remaining = duration * (1 - position)

  -- the speed VLC is playing at right now
  local rate, found = get_rate(input)
  local left = remaining / rate

  local outputString = string.format(" Time left    %s\n Finishes at  %s\n",
                                     hms(left), clock_in(left))
  if not found then
    outputString = outputString .. " (playback speed not available, assuming 1.0x)\n"
  end

  vlc.osd.message(outputString, channel1, top, 10000000)

  -- unchecks the extension in the View menu so the next click runs it again
  vlc.deactivate()
end

-- Deactivation hook
function deactivate()

end
