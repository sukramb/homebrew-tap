# Homebrew tap for Vassy

[Vassy](https://www.vassy.app/) is a macOS menu bar app that queues the Claude Code and
Codex sessions waiting on you. Source: [sukramb/vassy](https://github.com/sukramb/vassy).

```sh
brew install --cask sukramb/tap/vassy
```

Vassy updates itself, so `brew upgrade` leaves it alone unless you pass `--greedy`.

To remove it, take its hooks out of your agents first, then uninstall:

```sh
~/.vassy/hook --uninstall
brew uninstall --cask vassy
```

The cask is updated by Vassy's release script with every release.
