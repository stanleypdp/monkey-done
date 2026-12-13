---
name: monkey-done
description: Use when the person mentions the monkey, the monkey puppet meme or the done banner in Claude Code or Codex. Covers installing it, turning it on or off, showing it, uninstalling it, and fixing it when it doesn't appear or looks broken. Also use when they ask how to tell that the agent has finished, or which of several terminals is done, even if they don't name the monkey-done plugin.
---

# Monkey done

The monkey-done plugin adds one `Stop` hook. Every time the agent finishes a
turn, the hook prints the two-panel monkey puppet meme (`assets/monkey.txt`)
in the terminal, so a person with several terminal windows open can see which
session has finished. Use this skill to install the banner, change it or
answer questions about it.

## Turn it on: check for the plugin first

This file can't show the monkey after every turn. The plugin's `Stop` hook does
that, so a copied SKILL.md needs the plugin installed next to it. For "turn on
the monkey", "install the monkey" or "the monkey doesn't show up" in Claude
Code:

1. Run `claude plugin list` and look for `monkey-done@monkey-done`.
2. **Not listed:** install it.

   ```sh
   claude plugin marketplace add stanleypdp/monkey-done && claude plugin install monkey-done@monkey-done
   ```

   If the person asked to install it or turn it on, that is their go-ahead. If
   they only reported that it doesn't show up, say that the plugin is missing
   and ask before installing.
3. **Listed but disabled:** run `claude plugin enable monkey-done@monkey-done`,
   with the same rule about asking.
4. **Listed and enabled:** go to "It doesn't show up" below.
5. Run `claude plugin list` again, then tell the person that the monkey appears
   by itself from their next session.

If the install is blocked or denied, or the `claude` command isn't available in
the shell, stop there and don't try another route. Give the person these two
lines to type in their session:

```text
/plugin marketplace add stanleypdp/monkey-done
/plugin install monkey-done@monkey-done
```

In Codex, the person runs the installer from
https://github.com/stanleypdp/monkey-done#install-in-codex-cli and trusts the
hook once in `/hooks`.

## How it works

- `hooks/hooks.json` registers `scripts/monkey.sh` on the `Stop` event.
- The script prints `assets/monkey.json`, which is `{"systemMessage": "<art>"}`.
  Claude Code and Codex both show a hook's `systemMessage` to the person,
  outside the model's context, so the banner costs no tokens and never changes
  what the agent does. Hooks cannot write to the terminal directly (they run
  without a controlling terminal), which is why the art goes through
  `systemMessage`.
- The script never blocks the stop: it exits 0 and sets no `decision`, so it
  cannot cause a loop.

## Common requests

**Show the monkey now.** Read `assets/monkey.txt` from this plugin and put it
in a fenced code block, unchanged, so the spacing survives. If the file isn't
there, only the skill was copied: offer to install the plugin.

**Turn it off for now.** Tell the person to run `export MONKEY_DONE=off` in
the shell they start `claude` or `codex` from (the hook inherits that
environment). `unset MONKEY_DONE` turns it back on. To switch it off for good
in Claude Code: `claude plugin disable monkey-done`; in Codex, remove the
`Stop` entry that points at `monkey-done` from `~/.codex/hooks.json`.

**It doesn't show up.**
1. Claude Code: run `/hooks` and check that a `Stop` hook from `monkey-done`
   is listed. If not, `claude plugin list` should show the plugin as enabled;
   restart the session after installing.
2. Codex: hooks must be trusted once. Run `/hooks` in Codex and approve the
   monkey-done hook. A changed script needs approval again.
3. Check that `MONKEY_DONE` isn't set to `off`.
4. In `claude -p` (non-interactive) runs nothing is shown on purpose.

**The art looks broken.** The banner is 124 columns wide and Claude Code
indents it, so it needs about 130 columns. A narrower terminal
wraps the lines; widen the window or lower the font size. Use a monospace
font.

## Changing the art

Edit `assets/monkey.txt`, then regenerate the JSON the hook prints:

```sh
python3 scripts/build_json.py
```

Keep the art plain ASCII: escape codes and Unicode can render differently
across terminals and the Codex UI.
