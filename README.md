# toolbelt

Small macOS utilities, each in its own directory with an `install.sh`.

| Tool | What it does |
|------|--------------|
| [`micctl`](micctl/) | CLI for Core Audio input devices: get/set hardware mute and volume, check whether a device is recording. Reaches the device-level controls AppleScript can't. |
| [`keysend`](keysend/) | Synthesizes a keyboard chord with *real* modifier keydown/keyup events (the way hardware does it), for apps whose shortcut listeners ignore flags-only synthetic events. |
| [`blackout`](blackout/) | Blacks out the built-in display while external displays — display glasses on a plane, say — keep showing everything, mirrored or not. Toggled from a batarang in the menu bar. |
| [`flow-mic`](flow-mic/) | launchd daemon that saves/restores a mic's hardware mute state around Wispr Flow dictations: unmutes when recording starts, restores your previous state when it stops. |
| [`audio-switch`](audio-switch/) | Output-device switching scripts (receiver ↔ built-in speakers) with silent applet wrappers for Stream Deck dock/undock multi-actions. |
| [`ghostty-split`](ghostty-split/) | Splits the focused Ghostty pane 50/50 downward and starts a Claude Code session in it, in the same working directory. Driven by a Shortcuts.app hotkey. |
| [`srs`](srs/) | Spaced-repetition drills that pop up from the menu bar at random — terminal line editing in real zsh, Claude Code's prompt keys, lateral joins against DuckDB — with Leitner boxes, a daily streak and graduation. Holds off while a Focus is on. |
| [`daybreak`](daybreak/) | launchd agent that sets the desk up at 6:15 on weekday mornings: stops Amphetamine's live session allowing display sleep, wakes the displays, brings the amaran key light up to 15% at 3200K and the Govee light bars to 22%. Skips Thanksgiving and Christmas. All local — no cloud, no Stream Deck. |
| [`hammerspoon`](hammerspoon/) | Menu bar item for your open pull requests, bucketed by whether they can actually merge — CI state, conflicts, review — from one `gh` GraphQL call. Plus the Dracula-themed styling library it is built on. |

[srs](srs/) in action — a first popup teaches before it asks:

![srs: primer, lesson and rehearsal, then a graded card](srs/docs/images/first-contact.webp)

## Install

```sh
git clone <this repo> ~/workspace/toolbelt
~/workspace/toolbelt/bootstrap.sh
```

Binaries and scripts land in `~/.local/bin`. Swift tools compile with the stock
Command Line Tools (`swiftc`), no other dependencies. Tools can also be
installed individually via each directory's `install.sh`.

## Trust model

Deployed files are **copies**, not symlinks — `git pull` changes nothing on the
live system, including the login-persistent flow-mic daemon. Changes reach the
machine only through the explicit apply ritual:

```sh
./bootstrap.sh diff   # preview what apply would change
./bootstrap.sh        # rebuild, redeploy, restart daemons
```

Review the diff after every pull, then apply deliberately. Never automate the
apply.
