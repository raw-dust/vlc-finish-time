# Finish Time

A VLC extension that shows what time the current video will finish playing, and how much time is left, at the speed you are watching it.

```
 Time left    1:02:20
 Finishes at  09:47:27 PM
```

![Finish Time running in VLC](screenshot.jpg)

The time follows your system locale (12 or 24 hour). The message appears on the video for about 10 seconds.

## Install

Copy `Finish Time.lua` into VLC's extensions folder, then restart VLC.

| OS      | Folder                                            |
|---------|---------------------------------------------------|
| Linux   | `~/.local/share/vlc/lua/extensions/`              |
| Windows | `%APPDATA%\vlc\lua\extensions\`                   |
| macOS   | `~/Library/Application Support/org.videolan.vlc/lua/extensions/` |

Create the folder if it does not exist. VLC only looks for extensions at startup, so quit VLC completely and reopen it.

## Use

Play something, then choose **View → Finish Time**. Run it again at any time to refresh the numbers, for example after changing the playback speed.

## How it works

- The time left is the duration of the media times the part you haven't played yet, divided by the current playback speed.
- On VLC 3 the playback speed is the undocumented `rate` variable on the input object, `vlc.var.get(vlc.object.input(), "rate")`.
- VLC 3 stores speeds as integers, so a speed like 1.5x reads as 1.5015 and the numbers can be off by a second or two.
- If the speed can't be read, it assumes 1.0x and says so.

## Compatibility

Tested on VLC 3.0.23 on Linux.

## License

GPL-2.0-or-later. See `LICENSE`.
