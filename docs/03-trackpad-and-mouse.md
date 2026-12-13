# Trackpad and mouse

How the trackpad and a mouse feel. Tap to click and a faster pointer are the two that are noticed at once on a Mac without them.

## Summary

| Setting | On this Mac | Work profile |
|---|---|---|
| [Tap to click](#tap-to-click) | On | built-in setting |
| [Tracking speed](#tracking-speed) | 1.5 (the slider runs from 0 to 3) | built-in setting |
| [Force Click and haptic feedback](#force-click-and-haptic-feedback) | Off | built-in setting |
| [Look up with a three-finger tap](#look-up-with-a-three-finger-tap) | Tap with Three Fingers | built-in setting |
| [Click pressure](#click-pressure) | Medium (the macOS default) | built-in setting |
| [Secondary click](#secondary-click) | Click or tap with two fingers (the macOS default) | built-in setting |
| [Tap and drag](#tap-and-drag) | On, without drag lock | built-in setting |
| [Mouse scroll speed](#mouse-scroll-speed) | 0.5882 (around the middle of the slider) | built-in setting |
| [Double-click speed](#double-click-speed) | 1.1 seconds between clicks at most | built-in setting |

Apply this page: `./apply.sh trackpad`. Check it: `./verify.sh trackpad`.

Where a command says `-currentHost`, the value is stored for this one Mac, not for the user account in general.

## Settings

### Tap to click

A light tap counts as a click, so you do not have to press the trackpad down.

- **On this Mac:** On
- **By script:** `./apply.sh trackpad` runs:
  ```sh
  defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
  defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
  defaults -currentHost write -g com.apple.mouse.tapBehavior -int 2
  ```
- **By hand:** System Settings > Trackpad > Point & Click > Tap to click, switch on.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Tracking speed

How far the pointer moves for a given finger movement.

- **On this Mac:** 1.5 (the slider runs from 0 to 3)
- **By script:** `./apply.sh trackpad` runs:
  ```sh
  defaults write -g com.apple.trackpad.scaling -float 1.5
  ```
- **By hand:** System Settings > Trackpad > Point & Click > Tracking speed. Set the slider to the seventh mark of ten.
- **Basis:** FACT, read from this Mac.
- **Note:** The slider position is inferred from the value.
- **Work profile:** built-in setting.

### Force Click and haptic feedback

Force Click is the deeper second press. Off means the trackpad has a single click level and no extra tap feedback.

- **On this Mac:** Off
- **By script:** `./apply.sh trackpad` runs:
  ```sh
  defaults write com.apple.AppleMultitouchTrackpad ForceSuppressed -bool true
  defaults write com.apple.AppleMultitouchTrackpad ActuateDetents -int 0
  defaults write -g com.apple.trackpad.forceClick -bool false
  ```
- **By hand:** System Settings > Trackpad > Point & Click > Force Click and haptic feedback, switch off.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Look up with a three-finger tap

Tap a word with three fingers to look it up. This replaces the Force Click version once Force Click is off.

- **On this Mac:** Tap with Three Fingers
- **By script:** `./apply.sh trackpad` runs:
  ```sh
  defaults write com.apple.AppleMultitouchTrackpad TrackpadThreeFingerTapGesture -int 2
  defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadThreeFingerTapGesture -int 2
  defaults -currentHost write -g com.apple.trackpad.threeFingerTapGesture -int 2
  ```
- **By hand:** System Settings > Trackpad > Point & Click > Look up & data detectors > Tap with Three Fingers.
- **Basis:** FACT, read from this Mac.
- **Note:** macOS switches to this by itself when Force Click is turned off.
- **Work profile:** built-in setting.

### Click pressure

How hard you press for a click.

- **On this Mac:** Medium (the macOS default)
- **By script:** `./apply.sh trackpad` runs:
  ```sh
  defaults write com.apple.AppleMultitouchTrackpad FirstClickThreshold -int 1
  defaults write com.apple.AppleMultitouchTrackpad SecondClickThreshold -int 1
  ```
- **By hand:** System Settings > Trackpad > Point & Click > Click > Medium.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Secondary click

How to right-click on the trackpad.

- **On this Mac:** Click or tap with two fingers (the macOS default)
- **By script:** `./apply.sh trackpad` runs:
  ```sh
  defaults write com.apple.AppleMultitouchTrackpad TrackpadRightClick -bool true
  defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadRightClick -bool true
  defaults -currentHost write -g com.apple.trackpad.enableSecondaryClick -bool true
  ```
- **By hand:** System Settings > Trackpad > Point & Click > Secondary click > Click or Tap with Two Fingers.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Tap and drag

Double-tap and keep the finger down on the second tap to drag a window or a selection without pressing. Lifting the finger ends the drag (no drag lock).

- **On this Mac:** On, without drag lock
- **By script:** `./apply.sh trackpad` runs:
  ```sh
  defaults write com.apple.AppleMultitouchTrackpad Dragging -bool true
  defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Dragging -bool true
  defaults write com.apple.AppleMultitouchTrackpad DragLock -int 0
  defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad DragLock -bool false
  ```
- **By hand:** System Settings > Accessibility > Pointer Control > Trackpad Options > Use trackpad for dragging, switch on, Dragging style: Without Drag Lock.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Mouse scroll speed

How far one notch of a mouse wheel scrolls.

- **On this Mac:** 0.5882 (around the middle of the slider)
- **By script:** `./apply.sh trackpad` runs:
  ```sh
  defaults write -g com.apple.scrollwheel.scaling -float 0.5882
  ```
- **By hand:** System Settings > Mouse > Scrolling speed. The Mouse pane only appears while a mouse is connected.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Double-click speed

How quickly two clicks must follow each other to count as a double-click.

- **On this Mac:** 1.1 seconds between clicks at most
- **By script:** `./apply.sh trackpad` runs:
  ```sh
  defaults write -g com.apple.mouse.doubleClickThreshold -float 1.1
  ```
- **By hand:** System Settings > Accessibility > Pointer Control > Double-click speed.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

## Left at the macOS default

- **Natural scrolling:** on (content follows the fingers).
- **Gestures:** three-finger swipe up for Mission Control, three-finger swipe sideways between desktops, pinch to zoom, two-finger swipe from the right edge for notifications.
- **Three-finger drag:** off.
- **Mouse pointer speed and mouse buttons:** no stored value.
