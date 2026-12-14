# `cdev` with Gentle Shell and ChatGPT Subscription

This setup runs **Gentle Shell** inside `herdr` via `cdev` using your **ChatGPT subscription** (`openai-codex` OAuth flow) — without `OPENAI_API_KEY` and without pay-per-token OpenAI API billing.

## Requirements

- macOS with `herdr`, `jq`, and `nvim` installed (see [`bootstrap.sh`](../bootstrap.sh)).
- **Gentle Shell** (`gentle-shell >= 5.2.1`, bundling `pi >= 1.8.0`).
- An active **ChatGPT subscription** (Plus, Pro, Business, or Go) with Codex access.

## Installation

1. Clone/update the repo and run the bootstrap (or sync the profile directly):
   ```bash
   ./bootstrap.sh
   # or just sync the Gentle Shell profile:
   ./gentle-shell/sync-profile.sh
   ```
2. Ensure `~/.zshrc` is linked to `zsh/.zshrc` (handled by `bootstrap.sh`), which defines:
   ```zsh
   alias cdev="$HOME/.config/claude/dev"
   ```
3. Reload your shell:
   ```zsh
   source ~/.zshrc
   ```

## First Sign-In

1. Open a terminal inside `herdr` and navigate to a project directory.
2. Run:
   ```bash
   cdev
   ```
3. On the first run, `cdev` checks `gentle-shell auth check --provider openai-codex`. Because no session is stored yet, it automatically starts:
   ```bash
   gentle-shell auth login openai-codex
   ```
4. Complete the official OpenAI/ChatGPT OAuth sign-in in your browser.
5. Credentials are saved locally in `~/.gentle-shell/agent/auth.json` (outside this repository and ignored by `.gitignore`).

## Daily Usage with `cdev`

- Start a session (or pick an existing session for the current folder if one exists):
  ```bash
  cdev
  ```
- Pass any `pi` / `gentle-shell` flags directly:
  ```bash
  cdev --continue
  cdev --model gpt-6.1-terra
  ```
- Inside Gentle Shell, use `/model` to switch models or `/gentle:profiles` to select the `chatgpt-codex` profile.
- `cdev` keeps the `herdr` layout intact (right pane for `rail.mjs`, `edits` tab for `nvim`).

## Sign Out or Switch Accounts

- Remove the local ChatGPT/Codex credential (does not revoke your ChatGPT account):
  ```bash
  gentle-shell auth logout openai-codex
  ```
- Re-authenticate with another ChatGPT account:
  ```bash
  gentle-shell auth login openai-codex
  ```
  (Or simply run `cdev` again, which will detect the missing session and open login.)

## Verify No Pay-Per-Token API Is Used

1. Confirm `OPENAI_API_KEY` is not set in your shell:
   ```bash
   printenv OPENAI_API_KEY
   ```
   (Even if it were set in your environment, `claude/dev` runs `unset OPENAI_API_KEY` before launching `gentle-shell`.)
2. Confirm `openai-codex` is authenticated via subscription OAuth:
   ```bash
   gentle-shell auth check --provider openai-codex
   ```
   Expected output: `ready` (exit code `0`).
3. Inside Gentle Shell, run `/gentle:usage` to view your **ChatGPT subscription** Codex quota windows rather than API token billing.
