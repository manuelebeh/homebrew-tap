# Homebrew tap

Apps and tools by [manuelebeh](https://github.com/manuelebeh), installable with [Homebrew](https://brew.sh).

```sh
brew tap manuelebeh/tap
```

Or install one directly, without tapping first: `brew install manuelebeh/tap/<name>` for a command line tool,
`brew install --cask manuelebeh/tap/<name>` for an app.

## What is in here

| Name | What it is | Install | Status |
| --- | --- | --- | --- |
| [TidyMac](https://github.com/manuelebeh/TidyMac) | A free, open source Mac cleaner | `brew install --cask manuelebeh/tap/tidymac` for the app, `brew install manuelebeh/tap/tidymac` for the command line tool alone (one or the other) | No stable release yet: nothing to install until the first one. Release candidates are not published here, see the [releases page](https://github.com/manuelebeh/TidyMac/releases) |

## How it is laid out

- `Casks/<name>.rb`: apps.
- `Formula/<name>.rb`: command line tools.

Each project generates its own files at release time and copies them here, so do not edit them by hand. Problems with
an app go to that app's own repository, not here.

## License

MIT.
