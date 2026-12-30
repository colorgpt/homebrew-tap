# ColorGPT's Homebrew tap

```bash
brew install colorgpt/tap/keeptty
```

[keeptty](https://www.colorgpt.io/keeptty) undoes what your coding agent did to your files. Run `keeptty undo on` once, restart Claude Code, and `/keeptty:undo` puts back what the last turn changed, in the terminal you already use. It's also a terminal multiplexer for coding agents, with the tmux keys you know: after a crash, every pane returns with its output and Claude Code picks up the same conversation. The code is at [colorgpt/keeptty](https://github.com/colorgpt/keeptty).

## Update

```bash
brew upgrade keeptty
keeptty upgrade
```

The second line moves your running sessions to the new version. Nothing in them stops.

## Good to know

- It needs macOS 11 or later, on Apple Silicon or Intel. Linux is a preview: it needs glibc 2.34 or later on Intel and AMD (Ubuntu 22.04), and 2.39 or later on ARM (Ubuntu 24.04).
- brew installs the ready-made program from [keeptty's releases](https://github.com/colorgpt/keeptty/releases), after checking its SHA-256.
- If you installed keeptty with its install script before, remove that copy (`rm ~/.local/bin/keeptty`), or your terminal may keep starting the old one.
- Something doesn't work? [Tell us at colorgpt/keeptty](https://github.com/colorgpt/keeptty/issues).
