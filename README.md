# Monitor.io Homebrew Tap

Official [Homebrew](https://brew.sh) tap for [Monitor.io](https://monitor.io) command-line tools on macOS and Linux.

## Available Formulae

| Formula | Description | Repository | Docs |
|---|---|---|---|
| `monicli` | Official Monitor.io CLI for cron job monitoring, telemetry, and API management | [monitor-io/monicli](https://github.com/monitor-io/monicli) | [CLI Docs](https://monitor.io/docs/cli) |
| `crontab-dashboard` | Self-hosted, open-source web dashboard (Crontab Guru Dashboard) for managing local cron jobs | [monitor-io/crontab-dashboard](https://github.com/monitor-io/crontab-dashboard) | [Dashboard Guide](https://crontab.guru/dashboard.html) |

## Installation

Install a formula directly:

```bash
brew install monitor-io/tap/monicli
brew install monitor-io/tap/crontab-dashboard
```

Or add the tap once and install by name:

```bash
brew tap monitor-io/tap
brew install monicli
brew install crontab-dashboard
```

### Quick Start

- **Monicli:** Sign in to your Monitor.io account with `monicli auth login`, then inspect monitors (`monicli monitors list`) or sync cron jobs (`monicli sync`). See [monitor-io/monicli](https://github.com/monitor-io/monicli) for full usage.
- **Crontab Guru Dashboard:** Start the local dashboard with `crontab-dashboard` (default port `9000`). See [monitor-io/crontab-dashboard](https://github.com/monitor-io/crontab-dashboard) or [crontab.guru/dashboard.html](https://crontab.guru/dashboard.html) for configuration, systemd, and MCP setup.

## Upgrading & Uninstalling

```bash
brew update
brew upgrade monitor-io/tap/monicli
brew upgrade monitor-io/tap/crontab-dashboard
```

To uninstall:

```bash
brew uninstall monicli
brew uninstall crontab-dashboard
```

## Issues & Support

- Packaging or Homebrew formula issues: open an issue in this repository.
- Tool bugs or feature requests: open an issue in [monitor-io/monicli](https://github.com/monitor-io/monicli/issues) or [monitor-io/crontab-dashboard](https://github.com/monitor-io/crontab-dashboard/issues).
- General support: [support@monitor.io](mailto:support@monitor.io).
