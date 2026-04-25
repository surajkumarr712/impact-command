# git-impact

`git-impact` is a custom Git extension command that analyzes a source file, discovers local dependencies, and shows the Git impact for each dependency.

After installation, run:

```bash
git impact <file>
```

Example:

```bash
git impact app.js
```

## What It Does

- Supports JavaScript/TypeScript:
  - `import ... from '...'`
  - `import '...'`
  - `require('...')`
- Supports Python:
  - `import module`
  - `from module import x`
  - relative imports such as `from . import utils` and `from ..pkg import x`
  - multiline/parenthesized imports and alias imports (AST-based parsing)
- Supports many other languages via common include/import patterns:
  - `#include "..."` / `#include <...>`
  - `include "..."`, `@import "..."`, `require_relative "..."`, `source "..."` and similar quoted references
- Resolves local file references (relative, include-style, and repo-relative where applicable)
- Auto-resolves extensionless paths using a broad source extension list (`.js`, `.ts`, `.tsx`, `.py`, `.go`, `.rb`, `.php`, `.java`, `.c`, `.cpp`, etc.) plus index fallbacks for JS/TS
- Collects Git metadata per dependency:
  - file name
  - relative path
  - tracked/untracked
  - clean/modified/untracked
  - last commit hash
  - last commit author
  - last commit date
- Supports optional recursive dependency traversal
- Supports machine-readable JSON output
- Supports context-aware dependency explanation (`--explain`)
- Supports env/secret signal scanning for dependencies (`--security`)

## Installation

### Option 1: Local install (recommended)

```bash
chmod +x git-impact install.sh
./install.sh
```

This installs `git-impact` into `/usr/local/bin` by default.

If needed, install to a custom directory:

```bash
./install.sh "$HOME/bin"
```

Make sure that directory is in your `PATH`.

### Option 2: Manual install

```bash
chmod +x git-impact
cp git-impact /usr/local/bin/git-impact
```

## Usage

```bash
git impact <file>
```

Flags:

- `--recursive` Recursively inspect nested dependencies
- `--json` Output JSON
- `--explain` Show why a dependency is referenced and imported/used symbols
- `--security` Show env var usage and secret indicators per dependency file
- `--strict-secrets` Exit non-zero when high-confidence secret indicators are found
- `--max-findings` Max secret findings per file (default: `20`)
- `--help` Show command help

Examples:

```bash
git impact app.js
git impact src/app.ts --recursive
git impact src/main.py --recursive
git impact app.js --json
git impact app.js --explain --security
```

## Sample Output (Table)

```text
File: app.js

Dependencies found:
- ./utils.js
- ./config.js
- ./api/client.js

Git Impact Report:
File       State      Tracked    Commit  Author  Date
---------  ---------  ---------  ------  ------  -----------
utils.js   Modified   Tracked    91ab23  Suraj   2 days ago
config.js  Clean      Tracked    7fd992  John    5 days ago
client.js  Untracked  Untracked  -       -       -
```

## Sample Output (`--json`)

```json
{
  "file": "app.js",
  "recursive": false,
  "dependencies_found": [
    "utils.js",
    "config.js",
    "api/client.js"
  ],
  "git_impact_report": [
    {
      "file_name": "utils.js",
      "relative_path": "utils.js",
      "tracked": true,
      "state": "Modified",
      "last_commit_hash": "91ab23",
      "last_commit_author": "Suraj",
      "last_commit_date": "2 days ago"
    }
  ]
}
```

## Notes

- For JavaScript/TypeScript, package imports (for example `react`, `lodash`) are intentionally ignored.
- For Python, local modules are resolved when corresponding files exist in your repo.
- For other languages, extraction is pattern-based and best-effort; only references that resolve to real files are reported.
- Dependencies outside the current repository root are skipped.
- Secret detection is heuristic and intentionally masks sensitive literals in output.
- Non-resolvable imports are skipped safely.

## License

MIT. See [LICENSE](LICENSE).
