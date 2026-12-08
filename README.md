# MyLienFin

**Independent Mac client for ThinLinc servers.** Your Linux analysis
desktop, on your Mac: sharp on Retina displays, with files, clipboard and
windows that behave like the rest of macOS.

![Linux applications from a ThinLinc session, each in its own Mac window](images/hero.png)

```sh
brew install --cask ornlneutronimaging/mylienfin/mylienfin
```

## Highlights

- **Native on Apple Silicon.** No Rosetta 2, which Apple is phasing out.
- **Three ways to show your session**, switchable at any time:
  - **Desktop:** the whole Linux desktop in a window, or full screen
    across every display.
  - **Single App:** one Linux application by itself, sized like a Mac
    window.
  - **Separate Windows:** each Linux application is its own Mac window,
    next to your Mac apps in Mission Control, with its menus, close and
    minimize.
- **Sharp everywhere.** The desktop follows each display's scale, so text
  is crisp on Retina and external monitors alike.
- **Files and clipboard, both ways.** Drag files onto the desktop and out
  of it onto the Finder; copy and paste text and pictures.
- **Stays connected.** After a network drop or sleep it reconnects into
  the same session, in the same window.
- **Signs in the Mac way.** It uses your Mac's own ssh with keys, the SSH
  agent, Kerberos or a password kept in the Keychain.
- **Guided first run.** A short welcome sets up your server, and tours
  point at the controls that matter.

## Screenshots

**Desktop.** The whole Linux desktop in one Mac window, with the view
modes, keyboard guide and server load in the title bar.

![The Linux desktop in a Mac window](images/desktop.png)

## Requirements

- macOS 14 Sonoma or later
- Apple Silicon
- A ThinLinc server you can sign in to

## Upgrade from mThinLinc 1.0.2

If you installed from the old tap, quit mThinLinc and run:

```sh
brew tap ornlneutronimaging/mylienfin
brew reinstall --cask ornlneutronimaging/mylienfin/mylienfin
```

Homebrew replaces the old app bundle. Leave `--zap` off so your saved servers
and preferences are available when you first open MyLienFin. If macOS asks,
allow access to import your saved passwords.

## Update MyLienFin

```sh
brew update
brew upgrade --cask ornlneutronimaging/mylienfin/mylienfin
```

## Uninstall

```sh
brew uninstall --cask ornlneutronimaging/mylienfin/mylienfin
brew untap ornlneutronimaging/mylienfin
```

Add `--zap` to the uninstall to also remove saved servers and settings.
Saved passwords stay in the login keychain under `app.mylienfin.ssh`. After an upgrade, the original `app.mthinlinc.ssh` items and 1.0.2 settings also remain.

## Releases and defects

Each release is listed under Releases with what changed. Report a
defect under Issues with the version from MyLienFin → About and the
report from the Connection Log window's Save Report… button.

MyLienFin is not affiliated with Cendio AB. ThinLinc is a trademark of
Cendio AB.
