# Homebrew Tap for Canary

Official Homebrew tap for [Canary](https://osauer.dev/canary/) — a local Interactive Brokers (IBKR) MCP server, risk-desk CLI, and daemon.

## Install

```sh
brew install osauer/tap/canary
```

Or tap first:

```sh
brew tap osauer/tap
brew install canary
```

## Verify

```sh
canary status
canary brief
```

This formula installs the standard Canary binary (never `canary-trading`). See [github.com/osauer/canary](https://github.com/osauer/canary) and [osauer.dev/canary/docs/](https://osauer.dev/canary/docs/) for full setup and MCP host configuration.
