# daybreak

Sets the desk up at 6:15 on weekday mornings, so the Stream Deck does not
have to:

1. **Amphetamine** — switches *Allow display sleep* off, if a session is live
   and currently allows it.
2. **Displays** — woken if they are asleep. A locked Mac wakes to the lock
   screen.
3. **amaran Verge Max** — on, 15% at 3200K.
4. **Govee light bars** — on, 22%. Colour is left as it was.

```
daybreak status        # read everything, change nothing
daybreak run --force   # do it now, whatever the day or hour
daybreak run           # what launchd runs; obeys the calendar
daybreak devices       # list the lights amaran Desktop and the LAN can see
daybreak setup         # pick the two lights and save their ids
```

It skips weekends, Thanksgiving (fourth Thursday of November) and Christmas
Day. If the Mac is asleep at 6:15, launchd runs the job when it next wakes;
the script goes ahead if that is still before noon and skips it otherwise.

Each step stands alone. An app that is not running is left alone rather than
launched, a light that does not answer is logged and skipped, and a step
that is already where it should be is not touched. Every run adds its lines
to `~/.local/state/daybreak.log`.

## How it reaches things

Nothing goes through a cloud account or the Stream Deck.

- **Amphetamine** has an AppleScript dictionary (`session is active`,
  `display sleep allowed`, `prevent display sleep`). The change applies to
  the live session only, as it does from the menu.
- **Displays** are woken with `caffeinate -u`, which declares user activity.
- **amaran Desktop** listens on `ws://127.0.0.1:33782/ws`, which is what its
  Stream Deck plugin talks to. amaran Desktop has to be running, since it is
  the one holding the connection to the lamp.
- **Govee** bars answer the LAN API (UDP, multicast scan then port 4003).
  *LAN Control* has to stay switched on for the device in the Govee app. The
  address is looked up on every run.

## Which lights

The lamp's node id and the light bars' device id belong to this desk, not to
the repo, so they live in `~/.config/daybreak/config.json`:

```json
{
  "amaran_node": "…",
  "govee_device": "…"
}
```

`daybreak setup` finds both and writes that file. It asks amaran Desktop for
its lights and scans the LAN for Govee devices; where there is one candidate
it takes it, and where there are several it asks. Run it again after
replacing or re-pairing a light. `daybreak devices` only lists, marking the
saved ones. Until an id is saved that light's step fails with a pointer to
`daybreak setup`, and the other steps carry on.

The target values (15%, 3200K, 22%) are constants at the top of
`bin/daybreak`.

## Install

`./install.sh` copies the script to `~/.local/bin` and loads
`com.toolbelt.daybreak` from `~/Library/LaunchAgents`. Then run
`daybreak setup` once.

The first run from launchd may raise two macOS prompts, for controlling
Amphetamine (Automation) and for finding devices on the local network. Both
are one-time.

To stop it: `launchctl bootout gui/$(id -u)/com.toolbelt.daybreak` and
delete the plist.
