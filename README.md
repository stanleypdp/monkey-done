# monkey-done: see when Claude Code is finished

[![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-d97757)](#install-in-claude-code)
[![Codex CLI](https://img.shields.io/badge/Codex%20CLI-hook-111111)](#install-in-codex-cli)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

With several terminal windows open, it's hard to tell which Claude Code session
has finished and which is still working. **monkey-done** is a Claude Code plugin
(with a Codex CLI installer) that prints the monkey puppet meme as ASCII art at
the end of every finished turn. The window with the monkey at the bottom is the
one waiting for you.

## Install: paste one line

```sh
claude plugin marketplace add stanleypdp/monkey-done && claude plugin install monkey-done@monkey-done
```

Open a new Claude Code session and the monkey appears by itself after every
answer.

**Prefer to let Claude do it?** Paste this into Claude Code:

```text
Install the plugin from github.com/stanleypdp/monkey-done
```

**Copied only the skill?** Paste the same sentence. monkey-done is a plugin, and
its `Stop` hook is what shows the monkey. SKILL.md alone can't do that.

Claude may ask for permission first, because the plugin adds a hook. If your
permission settings block the install, use the terminal line above.

```text
 ____________________________________________________________  ____________________________________________________________
|                                                            ||                                                            |
|                                                            ||                                                            |
|                   _,.-~~~~-.,_                             ||                   _,.-~~~~-.,_                             |
|             _,-~`%%%%%%%%%%%%%%`~-._                       ||             _,-~`%%%%%%%%%%%%%%`~-._                       |
|          ,-'%%%%%%%%%%%%%%%%%%%%%%%%%`.                    ||          ,-'%%%%%%%%%%%%%%%%%%%%%%%%%`.                    |
|        ,'%%%%%%%%%%%%%%%%%%%%%,-~~-.%%%%`.                 ||        ,'%%%%%%%%%%%%%%%%%%%%%,-~~-.%%%%`.                 |
|       /%%%%%%%%%%%%%%%%%%%%%,'      `.%%%%%)               ||       /%%%%%%%%%%%%%%%%%%%%%,'      `.%%%%%)               |
|   _.-'%%%%%%%%%%%%%%%%%%%%%/          `~~~'                ||   _.-'%%%%%%%%%%%%%%%%%%%%%/          `~~~'                |
|  (%%%%%%%%%%%%%%%%%%%%%%%%/               \                ||  (%%%%%%%%%%%%%%%%%%%%%%%%/               \                |
|  )%%%%%%%%%###%%%%%%%%%%%|                 )               ||  )%%%%%%%%%###%%%%%%%%%%%|                 )               |
|  (%%%%%%%%%%%%%%####%%%%%|                 |               ||  (%%%%%%%%%%%%%%####%%%%%|                 |               |
|  (%%%%%%%%%%##########%%%|     .-""-.     .-.              ||  (%%%%%%%%%%##########%%%|     .-""-.     .-.              |
|  /%%%%%%%%#############%%\    /@@    \   /@  \             ||  /%%%%%%%%#############%%\    /    @@\   /  @\             |
| /%%%%%%%%###############%%\  |@@@     | |@   |             || /%%%%%%%%###############%%\  |     @@@| |   @|             |
|(%%%%%%###################%%\ |@@      | |    |             ||(%%%%%%###################%%\ |      @@| |    |             |
|(%%%%######################%%\ \      /  `--'               ||(%%%%######################%%\ \      /  `--'               |
|)%%#####%####################%\ `-..-'      .:)             ||)%%#####%####################%\ `-..-'      .:)             |
|(%#####%%%###################%%\.           ____            ||(%#####%%%###################%%\.           ____            |
|)%#####(`.####################%|.          /@@@@\           ||)%#####(`.####################%|.          /@@@@\           |
|(%%####`-'####################%|.         (@@@@@@)          ||(%%####`-'####################%|.         (@@@@@@)          |
| \%#######################%%%%%|..         `----'           || \%#######################%%%%%|..         `----'           |
|  `.######################%%%%%|.`~-------------~'          ||  `.######################%%%%%|.`~-------------~'          |
|    `-.###################%%%%%\.................'          ||    `-.###################%%%%%\.................'          |
|       `-._################%%%%%`-.:::::::::::.-'           ||       `-._################%%%%%`-.:::::::::::.-'           |
|  __.----~~`~~-.__##########%%%%%%%`-.______.-'             ||  __.----~~`~~-.__##########%%%%%%%`-.______.-'             |
| /            `~~--..__#######%%%%%%%%%%%%%%%%,'            || /            `~~--..__#######%%%%%%%%%%%%%%%%,'            |
||                      ``~~~--....______..--'|              |||                      ``~~~--....______..--'|              |
||   ___.--~~~~~~~~--._                       |              |||   ___.--~~~~~~~~--._                       |              |
|| .'/\/\/\/\/\/\/\/\/\`.                     |              ||| .'/\/\/\/\/\/\/\/\/\`.                     |              |
||/\/\'               `\/\                    |              |||/\/\'               `\/\                    |              |
||/'                    \/\                   |              |||/'                    \/\                   |              |
||                       \/\                  |              |||                       \/\                  |              |
||                        \/\                 |              |||                        \/\                 |              |
|____________________________________________________________||____________________________________________________________|
```

## The problem: which terminal is done?

You run Claude Code in four terminal windows. One has finished, two are still
working, and one finished ten minutes ago. At a glance they look alike: a wall
of text with a prompt under it. So you click through the windows and read the
last lines of each one.

monkey-done puts a 35-line picture under the final answer, big enough to
recognise without reading anything. It appears each time Claude finishes
answering and hands control back to you, so a long session shows it many times.

## Install in Claude Code

Use the [one-line install](#install-paste-one-line) above, or type this inside a
Claude Code session:

```text
/plugin marketplace add stanleypdp/monkey-done
/plugin install monkey-done@monkey-done
```

It starts working in your next session. Run `/hooks` to see the `Stop` hook
from monkey-done in the list.

## Install in Codex CLI

One command (needs `python3`):

```sh
curl -fsSL https://raw.githubusercontent.com/stanleypdp/monkey-done/main/install-codex.sh | sh
```

The installer copies the script to `~/.codex/monkey-done/` and adds a `Stop`
hook to `~/.codex/hooks.json` next to any hooks you already have. Start
Codex, run `/hooks` once and trust the monkey-done hook: Codex asks for that
for every new hook.

## How it works

1. The agent ends its turn and fires the `Stop` hook.
2. `scripts/monkey.sh` prints `assets/monkey.json`, which is
   `{"systemMessage": "<the art>"}`.
3. Claude Code and Codex show a hook's `systemMessage` to you, under the
   answer.

The art never enters the model's context, so it costs no tokens and doesn't
change what the agent does. The hook exits 0 without a `decision`, so it can
never block a stop or start a loop. The script is plain `sh` and `cat`: no
Node, Python or jq at runtime.

## Turn it off

| | Claude Code | Codex CLI |
|---|---|---|
| Mute for this shell | `export MONKEY_DONE=off` | `export MONKEY_DONE=off` |
| Unmute | `unset MONKEY_DONE` | `unset MONKEY_DONE` |
| Disable | `claude plugin disable monkey-done` | `sh install-codex.sh --uninstall` |
| Remove | `claude plugin uninstall monkey-done` | `sh install-codex.sh --uninstall` |

## FAQ

**How do I know which Claude Code terminal has finished?**
Install monkey-done and look for the monkey. Each session prints it in its own
window when the turn ends, so the windows without it at the bottom are still
working or waiting for a permission answer.

**How do I get notified when Claude Code finishes?**
Install monkey-done. Every finished turn ends with the monkey in your
terminal. If you also want a desktop notification or a sound, add a
`Notification` hook next to it; the two don't conflict.

**Does it work with Codex?**
Yes. The Codex installer registers the same hook in `~/.codex/hooks.json`.
The repo also ships `.codex-plugin/plugin.json` for the Codex desktop app.

**Why don't I see anything?**
Check `/hooks` (Claude Code) or trust the hook in `/hooks` (Codex), start a
new session after installing, and make sure `MONKEY_DONE` isn't `off`.
Nothing shows in non-interactive `claude -p` runs.

**The lines are broken.**
The art is 124 columns wide and Claude Code indents it, so the window needs
about 130 columns. In a narrower one the lines wrap; widen the terminal or
lower the font size.

**Can I use my own picture?**
Edit `assets/monkey.txt` (plain ASCII) and run `python3 scripts/build_json.py`.

**Is there a skill too?**
Yes, `skills/monkey-done/SKILL.md`, and the plugin includes it. Ask Claude to
"turn on the monkey", "show the monkey" or "turn the monkey off".

## Repository layout

```text
.claude-plugin/plugin.json        Claude Code plugin manifest
.claude-plugin/marketplace.json   Claude Code marketplace (this repo)
.codex-plugin/plugin.json         Codex plugin manifest
.agents/plugins/marketplace.json  Codex marketplace
hooks/hooks.json                  Stop hook, shared by both tools
scripts/monkey.sh                 prints the art as systemMessage
scripts/build_json.py             rebuilds monkey.json after you edit the art
assets/monkey.txt                 the ASCII art
skills/monkey-done/SKILL.md       skill: show, mute, troubleshoot
install-codex.sh                  Codex CLI installer
```

---

## Po polsku

Przy wielu otwartych oknach terminala trudno zauważyć, w którym Claude Code już
skończył, a w którym jeszcze pracuje. **monkey-done** to plugin do Claude Code
(z instalatorem dla Codex CLI), który na koniec każdej odpowiedzi agenta
wyświetla w terminalu małpkę z mema „monkey puppet” w ASCII. Okno z małpką na
dole to okno, które czeka na Ciebie.

### Instalacja w Claude Code

```sh
claude plugin marketplace add stanleypdp/monkey-done && claude plugin install monkey-done@monkey-done
```

Albo w sesji: `/plugin marketplace add stanleypdp/monkey-done`, potem
`/plugin install monkey-done@monkey-done`. Działa od następnej sesji.

### Instalacja w Codex CLI

```sh
curl -fsSL https://raw.githubusercontent.com/stanleypdp/monkey-done/main/install-codex.sh | sh
```

Potem w Codex wpisz raz `/hooks` i zatwierdź hook monkey-done.

### Jak to działa

Plugin dodaje jeden hook `Stop`. Gdy agent kończy turę, skrypt zwraca
`{"systemMessage": "<małpka>"}`, a CLI pokazuje tę wiadomość Tobie. Małpka
nie trafia do kontekstu modelu, więc nie zużywa tokenów, i nigdy nie blokuje
zakończenia tury.

### Wyłączanie

- Na chwilę: `export MONKEY_DONE=off` (z powrotem: `unset MONKEY_DONE`).
- Na stałe w Claude Code: `claude plugin disable monkey-done` albo
  `claude plugin uninstall monkey-done`.
- W Codex: `sh install-codex.sh --uninstall`.

### Wskazówki

- Małpka ma 124 kolumny, a Claude Code dodaje wcięcie, więc okno powinno mieć
  około 130 kolumn. W węższym linie się zawiną.
- W trybie `claude -p` nic się nie wyświetla.
- Skill `monkey-done`: poproś Claude'a „pokaż małpkę” albo „wyłącz małpkę”.
- Własna grafika: edytuj `assets/monkey.txt` i uruchom `python3 scripts/build_json.py`.

---

License: MIT. The ASCII art is a fan rendering of the monkey puppet meme.
