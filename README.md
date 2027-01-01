# yanctab Marketplace

A Claude Code plugin marketplace hosting tools and workflows for development.

## Available Plugins

- **[ywflow](https://github.com/yanctab/ywflow-claude-plugin)** — Repeatable, deterministic development workflow for new projects via a Makefile contract
- **ywflow-dev** — Local development version of ywflow (for plugin developers)
- **[skali](https://github.com/yanctab/skali-claude-plugin)** — Workflow and guard rails for building skali platform and project repos with coding agents, via the just recipe contract
- **skali-dev** — Local development version of skali (for plugin developers)

## Installation

### Official Installation (Stable Version)

Add the marketplace to Claude Code:

```
/plugin marketplace add yanctab/yanctab-claude-marketplace
```

Then install a plugin:

```
/plugin install <plugin-name>@yanctab-marketplace
/reload-plugins
```

To receive updates when new versions are released:

```
/plugin marketplace update yanctab-marketplace
/reload-plugins
```

### Local Development Installation

For plugin developers: if a plugin offers a `-dev` variant, you can install the development version to test local changes across multiple sessions.

Clone both the marketplace and plugin repos as siblings:

```bash
workspace/
├── yanctab-marketplace/
└── <plugin-name>/
```

Then add the local marketplace:

```
/plugin marketplace add /path/to/yanctab-marketplace
/plugin install <plugin-name>-dev@yanctab-marketplace
/reload-plugins
```

Now edits to the local plugin are picked up on each `/reload-plugins`.

**Example:** For ywflow development:
```
/plugin install ywflow-dev@yanctab-marketplace
```

## Adding New Plugins

To add a new plugin to this marketplace:

1. Create the plugin in its own repository
2. Ensure it has a `.claude-plugin/plugin.json` manifest
3. Add entries to `.claude-plugin/marketplace.json`:

**Official/Stable Version:**

```json
{
  "name": "plugin-name",
  "description": "Brief description of the plugin",
  "source": {
    "source": "github",
    "repo": "yanctab/plugin-name",
    "ref": "v1.0.0"
  },
  "version": "1.0.0",
  "author": {
    "name": "yanctab"
  },
  "category": "development",
  "license": "MIT"
}
```

**Local Development Version (Optional):**

```json
{
  "name": "plugin-name-dev",
  "description": "plugin-name - local development version (tracks latest commits)",
  "source": "../plugin-name",
  "author": {
    "name": "yanctab"
  },
  "category": "development",
  "license": "MIT"
}
```

Both entries go in the `plugins` array in `.claude-plugin/marketplace.json`.

4. Open a pull request, and publish it as described below

## Working on This Marketplace

The work is on Gitea, in the project of [skali-factory](https://github.com/yanctab/skali-factory).
GitHub, where Claude Code installs from, gets `main` when it is synced:

- `just setup` gets the plugins at their pinned commits
- `just update` pulls, then runs `just setup` (see below)
- `just lint` checks the manifest
- `just test` runs the lint, and checks the recipes and the manifest
- in skali-factory, `just sync skali yanctab-claude-marketplace` opens a
  pull request there, which you merge on GitHub. Sync `skali-claude-plugin` first
  when its pin moved.

## Internal Releases of skali

How a change in the skali plugin reaches the sessions of a developer who has
added this marketplace as a folder. Releases beyond that are not covered here.

1. The pull request of the change is merged to `main` of `skali-claude-plugin`
   on Gitea.
2. The orchestrating session opens one pull request in this repo on Gitea that
   moves the pin of `plugins/skali-dev` to that `main`. It covers all plugin
   merges since the last bump.
3. The developer merges it.
4. The developer runs `just update` in the marketplace folder, the one given to
   `/plugin marketplace add`, on its `main` branch.
5. The developer restarts the sessions, or runs `/reload-plugins` in each.

The first time, when the folder has no `update` recipe yet, run
`git pull && just setup` there.

The version in the plugin's manifest does not have to change for this, and
`claude plugin update` is not needed.

### Names and versions

The plugin's manifest is named `skali`, and it is the only place with its
version: the `skali` entry of the marketplace has none. The `skali-dev` entry
has a name of its own because it is the local development entry: it installs the
plugin from `plugins/skali-dev` in the marketplace folder, beside the `skali`
entry that installs from GitHub.

### What the version probe compares

The version probe says whether the sessions run old skills. It compares

- the commit checked out in `plugins/skali-dev` of the marketplace folder, which
  is the installed `skali-dev`, with
- the commit that `main` of this repo on Gitea pins for `plugins/skali-dev`.

When the checkout is behind, the command to run is `just update` in the
marketplace folder, followed by step 5.

It does not go by the version and commit in Claude Code's record of installed
plugins: with Claude Code 2.1.358 the sessions load `skali-dev` from the folder,
not from the copy in that record. A merge in the plugin that no bump has pinned
yet does not count as behind.

## About This Marketplace

This marketplace aggregates Claude Code plugins built by yanctab. Each plugin has its own repository with complete documentation, issues, and contribution guidelines.

Visit individual plugin repositories for:
- Detailed installation instructions
- Feature documentation
- Usage examples
- Troubleshooting and support

## License

Each plugin in this marketplace has its own license. See individual plugin repositories for details.

### Usage

After installation, you can use the plugin's skills. For example:

```
/ywflow:execute <issue-number>
/ywflow:init-project
/ywflow:planning-session
```

Run `/help` to see all available skills from the ywflow plugin.

## About yanctab Marketplace

This marketplace provides Claude Code with development workflow tools built around a Makefile contract. Each plugin follows standard project conventions for building, testing, linting, and releasing.

## Managing Plugins

### Update all plugins

To update plugins in this marketplace to their latest versions:

```
/plugin marketplace update yanctab-marketplace
```

Then reload plugins:

```
/reload-plugins
```

### View installed plugins

```
/plugin list
```

## Adding New Plugins

To add a new plugin to this marketplace:

1. Create the plugin in its own repository (e.g., `https://github.com/yanctab/my-plugin`)
2. Ensure it has a `.claude-plugin/plugin.json` manifest
3. Add an entry to `.claude-plugin/marketplace.json`:

```json
{
  "name": "my-plugin",
  "description": "Description of the plugin",
  "source": {
    "source": "github",
    "repo": "yanctab/my-plugin"
  },
  "version": "1.0.0"
}
```

4. Push the changes to this repository

## Support

For issues or questions about plugins in this marketplace, visit the individual plugin repositories or create an issue in this repository.

## License

Each plugin in this marketplace has its own license. See individual plugin repositories for details.
