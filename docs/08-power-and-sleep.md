# Power and sleep

When the Mac sleeps and what keeps it awake. This Mac is kept always on while plugged in, on purpose, including with the lid shut.

Three layers do that, from plain to heavy: the macOS power settings, Vorssaint's keep-awake while on power, and Vorssaint's closed-lid support.

## Summary

| Setting | On this Mac | Work profile |
|---|---|---|
| [On the power adapter: never sleep](#on-the-power-adapter-never-sleep) | sleep 0 | needs admin rights |
| [On the power adapter: display never turns off](#on-the-power-adapter-display-never-turns-off) | displaysleep 0 | needs admin rights |
| [On battery: sleep after 1 minute, display off after 2](#on-battery-sleep-after-1-minute-display-off-after-2) | sleep 1, displaysleep 2 (macOS defaults) | built-in setting |
| [Vorssaint keep-awake while on power](#vorssaint-keep-awake-while-on-power) | On: only while connected to power, display may sleep | third-party app, check policy first |
| [Keep-awake stops at 20% battery](#keep-awake-stops-at-20-battery) | 20 | third-party app, check policy first |
| [Closed-lid keep-awake](#closed-lid-keep-awake) | On | needs admin rights |
| [System sleep disabled](#system-sleep-disabled) | SleepDisabled 1 | needs admin rights |
| [Sudoers rule for closed-lid keep-awake](#sudoers-rule-for-closed-lid-keep-awake) | /etc/sudoers.d/vorssaint-clamshell exists | needs admin rights |
| [Keep-awake menu bar icon](#keep-awake-menu-bar-icon) | Icon vorssaint, tint orange, right-click toggle on | third-party app, check policy first |
| [Mouse jiggle interval](#mouse-jiggle-interval) | 5 minutes | personal only, never on a work machine |
| [FileVault disk encryption](#filevault-disk-encryption) | On | built-in setting |

Apply this page: `./apply.sh power`. Check it: `./verify.sh power`.

## Settings

### On the power adapter: never sleep

Plugged in, the Mac does not go to sleep by itself.

- **On this Mac:** sleep 0
- **By script:** `./apply.sh power` runs `sudo pmset -c sleep 0` after saying so and asking.
- **By hand:** System Settings > Battery > Options > Prevent automatic sleeping on power adapter when the display is off, switch on.
- **Basis:** FACT, read from this Mac.
- **Why:** This Mac being always on is deliberate.
- **Security:** A Mac that never sleeps stays reachable for longer. On a work Mac the employer's power policy decides.
- **Work profile:** needs admin rights.

### On the power adapter: display never turns off

Plugged in, the screen does not switch off by itself.

- **On this Mac:** displaysleep 0
- **By script:** `./apply.sh power` runs `sudo pmset -c displaysleep 0` after saying so and asking.
- **By hand:** System Settings > Lock Screen > Turn display off on power adapter when inactive > Never.
- **Basis:** FACT, read from this Mac.
- **Work profile:** needs admin rights.

### On battery: sleep after 1 minute, display off after 2

Unplugged, the Mac sleeps quickly to save charge.

- **On this Mac:** sleep 1, displaysleep 2 (macOS defaults)
- **By script:** Not scripted. `verify.sh` checks both.
- **By hand:** System Settings > Lock Screen > Turn display off on battery when inactive > 2 minutes.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Vorssaint keep-awake while on power

Vorssaint holds the Mac awake whenever the charger is connected, with no time limit, and lets the screen sleep on its own.

- **On this Mac:** On: only while connected to power, display may sleep
- **By script:** `./apply.sh power` runs:
  ```sh
  defaults write com.vorssaint.utils featureAvailable.keepAwake -bool true
  defaults write com.vorssaint.utils keepAwakeConnectedToPower -bool true
  defaults write com.vorssaint.utils keepAwakeAllowDisplaySleep -bool true
  defaults write com.vorssaint.utils defaultDurationMinutes -int 0
  defaults write com.vorssaint.utils keepAwakeSwitchUsesUntil -bool false
  ```
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > Keep Awake: enable, Automation > Connected to power, Allow display sleep on, default duration Indefinitely.
- **Basis:** FACT, read from this Mac.
- **Why:** Chosen instead of a separate keep-awake app.
- **Security:** Keeps the machine awake. On a work Mac this can conflict with idle-lock policy.
- **Work profile:** third-party app, check policy first.

### Keep-awake stops at 20% battery

If the Mac ends up on battery, Vorssaint's keep-awake lets go at 20%.

- **On this Mac:** 20
- **By script:** `./apply.sh power` runs:
  ```sh
  defaults write com.vorssaint.utils batteryLimitPercent -int 20
  ```
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > Keep Awake > Battery cutoff > 20%.
- **Basis:** FACT, read from this Mac.
- **Note:** Not verified: whether reaching the cutoff also switches system sleep back on when closed-lid support has disabled it. Until that is checked, do not count on the cutoff to put a closed Mac to sleep.
- **Work profile:** third-party app, check policy first.

### Closed-lid keep-awake

The Mac keeps running with the lid shut (for long tasks while it sits closed). The screen dims when the lid closes.

- **On this Mac:** On
- **By script:** Not scripted. Switching it on needs Vorssaint's own administrator prompt, so it is done in the app. `verify.sh` reads the two values.
  Stored as: `com.vorssaint.utils clamshellPreferred` = `true`, `com.vorssaint.utils dimScreenOnLidClose` = `true`
- **By hand:** Vorssaint > Settings > Keep Awake > Closed-lid support, switch on and approve the administrator prompt.
- **Basis:** FACT, read from this Mac.
- **Why:** Kept in its narrow form: the rule allows two fixed commands and nothing else.
- **Security:** Vorssaint installs a sudoers rule so it can switch system sleep off and on without a password. See the security notes on this page.
- **Work profile:** needs admin rights.

### System sleep disabled

The system-wide switch that closed-lid keep-awake flips. While it is 1 the Mac does not sleep, lid open or shut.

- **On this Mac:** SleepDisabled 1
- **By script:** Not scripted. Vorssaint sets it through its sudoers rule. `verify.sh` reads `pmset -g`.
  Stored as: `com.vorssaint.utils vorssDisabledSleep` = `true`
- **By hand:** Set by Vorssaint. To clear it by hand: `sudo pmset disablesleep 0`.
- **Basis:** FACT, read from this Mac.
- **Work profile:** needs admin rights.

### Sudoers rule for closed-lid keep-awake

A file in /etc/sudoers.d that lets this one user run exactly two commands as root without a password: `pmset disablesleep 1` and `pmset disablesleep 0`.

- **On this Mac:** /etc/sudoers.d/vorssaint-clamshell exists
- **By script:** Not scripted. Vorssaint creates it when you approve its prompt. `verify.sh` checks the file exists.
- **By hand:** Created by Vorssaint. To remove: `sudo rm /etc/sudoers.d/vorssaint-clamshell`.
- **Basis:** INFERENCE. That the file exists is a fact. Its contents are readable only by root, so the two commands are taken from Vorssaint's published source, not read from this Mac.
- **Work profile:** needs admin rights.

### Keep-awake menu bar icon

How the keep-awake control looks and behaves in the menu bar: Vorssaint icon, orange when active, right-click toggles it.

- **On this Mac:** Icon vorssaint, tint orange, right-click toggle on
- **By script:** `./apply.sh power` runs:
  ```sh
  defaults write com.vorssaint.utils keepAwakeActiveIcon -string vorssaint
  defaults write com.vorssaint.utils keepAwakeIconTint -string orange
  defaults write com.vorssaint.utils keepAwakeRightClickToggle -bool true
  ```
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > Keep Awake > Menu bar.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Mouse jiggle interval

Vorssaint can nudge the pointer on a timer so apps think you are present. Only the interval is stored.

- **On this Mac:** 5 minutes
- **By script:** not written by `apply.sh`. `verify.sh` reads `com.vorssaint.utils keepAwakeMouseJiggleIntervalMinutes` (expects `5`).
- **By hand:** Vorssaint > Settings > Keep Awake > Mouse jiggle.
- **Basis:** INFERENCE. The interval is a fact. Whether jiggling is switched on could not be read: no on/off key is stored, which suggests it is off.
- **Security:** A mouse jiggler defeats idle locking and presence detection. Do not use it on a work machine.
- **Work profile:** personal only, never on a work machine.

### FileVault disk encryption

Encrypts the whole disk so a stolen Mac cannot be read.

- **On this Mac:** On
- **By script:** Not scripted. `verify.sh` runs `fdesetup status`.
- **By hand:** System Settings > Privacy & Security > FileVault. Offered during first setup.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

## Security notes

- **Always awake:** a Mac that never sleeps on power stays reachable on the network, and if the screen is not locked it is open to anyone who walks up to it. Disk encryption protects a Mac that is shut down. Once the disk has been unlocked at startup, only the screen lock protects it.
- **The sudoers rule:** closed-lid support works by switching system sleep off (`pmset disablesleep 1`), which needs root. Vorssaint installs a rule in `/etc/sudoers.d` so it can run that one command, and its opposite, without asking for a password each time. The rule is narrow, but it is still a standing change to who may run what as root.
- **If Vorssaint is removed** while sleep is disabled, the Mac stays unable to sleep. Clear it with `sudo pmset disablesleep 0`, and delete the rule with `sudo rm /etc/sudoers.d/vorssaint-clamshell`.
- **Heat and battery:** a closed laptop that keeps working has less airflow. While system sleep is disabled the Mac keeps running with the lid shut, on battery too, so an unplugged Mac in a bag may run until the battery is flat. The 20% cutoff releases Vorssaint's keep-awake, but it is not verified that it also switches system sleep back on. Before the Mac goes in a bag, run `pmset -g | grep SleepDisabled`. If it shows 1, run `sudo pmset disablesleep 0`.

## Left at the macOS default

- **Wake for network access:** on while on power.
- **Power Nap, Low Power Mode, Optimised Battery Charging:** macOS defaults.
- **Require password after the screen locks:** not readable without administrator rights, so not recorded.
- **Software update settings:** deliberately left alone and not recorded.
