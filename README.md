# monkey-done 🐒

**PL** · [EN below](#english)

Po każdej skończonej turze Claude Code (i Codex CLI) w terminalu pojawia się
małpka z mema „monkey puppet”. Od razu widać, że agent skończył i czeka na Ciebie.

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

## Instalacja

**Claude Code** (jedno polecenie w terminalu):

```sh
claude plugin marketplace add stanleypdp/monkey-done && claude plugin install monkey-done@monkey-done
```

albo w sesji Claude Code: `/plugin marketplace add stanleypdp/monkey-done`, potem
`/plugin install monkey-done@monkey-done`. Działa od następnej sesji.

**Codex CLI** (jedno polecenie, potrzebny `python3`):

```sh
curl -fsSL https://raw.githubusercontent.com/stanleypdp/monkey-done/main/install-codex.sh | sh
```

Potem w Codex wpisz raz `/hooks` i zaufaj hookowi monkey-done (Codex wymaga
tego dla każdego nowego hooka).

## Jak to działa

Plugin rejestruje jeden hook `Stop`. Gdy agent kończy turę, skrypt
`scripts/monkey.sh` zwraca `{"systemMessage": "<małpka>"}`, a CLI pokazuje
tę wiadomość Tobie. Małpka nie trafia do kontekstu modelu, więc nie zużywa
tokenów i nie zmienia pracy agenta. Hook nigdy nie blokuje zakończenia tury.

## Wyłączanie

- Na chwilę: `export MONKEY_DONE=off` (włączenie: `unset MONKEY_DONE`).
- Na stałe w Claude Code: `claude plugin disable monkey-done` albo
  `claude plugin uninstall monkey-done`.
- W Codex: `sh install-codex.sh --uninstall` (albo
  `curl -fsSL https://raw.githubusercontent.com/stanleypdp/monkey-done/main/install-codex.sh | sh -s -- --uninstall`).

## Wskazówki

- Małpka ma 123 kolumny szerokości. W węższym oknie linie się zawiną, więc najlepiej wygląda w terminalu na pełnym ekranie.
- W trybie `claude -p` nic się nie wyświetla (tak działa ten tryb).
- Zawiera też skill `monkey-done`: zapytaj Claude'a „pokaż małpkę” albo
  „jak wyłączyć małpkę”.
- Własna grafika: edytuj `assets/monkey.txt` i uruchom `python3 scripts/build_json.py`.

---

## English

After every finished turn in Claude Code (and Codex CLI) the monkey puppet
meme shows up in your terminal, so you can see at a glance that the agent is
done and waiting for you.

### Install

**Claude Code** (one command):

```sh
claude plugin marketplace add stanleypdp/monkey-done && claude plugin install monkey-done@monkey-done
```

or inside a session: `/plugin marketplace add stanleypdp/monkey-done`, then
`/plugin install monkey-done@monkey-done`. It works from the next session on.

**Codex CLI** (one command, needs `python3`):

```sh
curl -fsSL https://raw.githubusercontent.com/stanleypdp/monkey-done/main/install-codex.sh | sh
```

Then run `/hooks` once in Codex and trust the monkey-done hook (Codex asks for
this for every new hook).

### How it works

The plugin registers a single `Stop` hook. When the agent ends its turn,
`scripts/monkey.sh` returns `{"systemMessage": "<monkey>"}` and the CLI shows
that message to you. The art never enters the model's context, so it costs no
tokens and doesn't change what the agent does. The hook never blocks the stop.

### Turning it off

- For now: `export MONKEY_DONE=off` (back on: `unset MONKEY_DONE`).
- For good in Claude Code: `claude plugin disable monkey-done` or
  `claude plugin uninstall monkey-done`.
- In Codex: `sh install-codex.sh --uninstall`.

### Notes

- The art is 123 columns wide; narrower windows wrap it, so it looks best in a full-width terminal.
- Nothing is shown in `claude -p` runs.
- A `monkey-done` skill is included: ask Claude to "show the monkey" or
  "turn the monkey off".
- Custom art: edit `assets/monkey.txt` and run `python3 scripts/build_json.py`.

### Layout

```text
.claude-plugin/plugin.json        Claude Code plugin manifest
.claude-plugin/marketplace.json   Claude Code marketplace (this repo)
.codex-plugin/plugin.json         Codex plugin manifest
.agents/plugins/marketplace.json  Codex marketplace
hooks/hooks.json                  Stop hook (shared)
scripts/monkey.sh                 prints the art as systemMessage
assets/monkey.txt / monkey.json   the art
skills/monkey-done/SKILL.md       skill: show, mute, troubleshoot
install-codex.sh                  Codex CLI installer
```

License: MIT. The ASCII art is a fan rendering of the "monkey puppet" meme.
