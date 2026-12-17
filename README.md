## csMacDots

Agni Datta’s macOS shell and application configuration. [yadm](https://yadm.io/) manages it, and it holds the XDG configuration under `.config/` together with selected dotfiles in the home folder.

### Status

The files encode a personal workstation configuration, so review every path, Homebrew assumption and command before you apply the repository to another account or host.

### Backups and restore

[csbackup](https://github.com/agni-datta/csBackup) keeps this repository current. A scheduled `csbackup backup` saves the package lists to `.config/csbackup/packages/` (the Brewfile, uv tools and VS Code extensions), commits the changes to tracked files, and pushes them. It never adds new files on its own, and it refuses to commit a file whose added lines look like a credential. Its settings live in `.config/csbackup/config.toml`, which this repository tracks as well.

On a new machine, install csbackup and run `csbackup restore --repo https://github.com/agni-datta/csMacDots.git`. It installs yadm when it is missing, clones this repository, decrypts the secret files, and installs the saved packages, asking before each step.

### AI Configuration Backups

yadm manages only `.claude/CLAUDE.md`, `.claude/settings.json`, `.codex/AGENTS.md`, `.codex/config.toml` and `.codex-switcher/settings.json`, and the ignore rules exclude the rest of those folders.

The exact paths in `.config/yadm/encrypt` select `.codex/auth.json` and `.codex-switcher/accounts.json` for GPG encryption, while their local copies stay available to the applications. The encrypted archive is `.local/share/yadm/archive`, and its recipient is the GPG key set in `.config/yadm/config`, so keep the matching private key somewhere safe for recovery. csbackup encrypts the archive again whenever one of these files changes, and you can still refresh it by hand.

```sh
yadm encrypt
```

List the archive's files with `yadm decrypt -l`. On a replacement machine, import the matching GPG private key before you run `yadm decrypt`, because decryption writes the archived files into the home folder.

### License

No separate license is provided; applicable law reserves all otherwise ungranted rights.
