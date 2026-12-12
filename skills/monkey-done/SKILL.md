---
name: monkey-done
description: Shows, explains, mutes or fixes the monkey puppet ASCII art that the monkey-done plugin prints in the terminal when Claude Code or Codex finishes a turn. Use it whenever the person mentions the monkey, the monkey puppet meme, the done banner, a notification when Claude is finished, or asks how to tell that the agent has finished or which of several terminals is done, or wants to mute, re-enable, uninstall or troubleshoot it, even if they don't name the plugin.
---

# Monkey done

The monkey-done plugin adds one `Stop` hook. Every time the agent finishes a
turn, the hook prints the two-panel monkey puppet meme (`assets/monkey.txt`)
in the terminal, so a person with several terminal windows open can see which
session has finished. The skill exists so that you can answer questions about that banner and
change its behaviour without guessing.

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
in a fenced code block, unchanged, so the spacing survives.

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
