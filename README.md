<div align="center">

## 43pr Setup — MangoWC / Void Linux port

A port of 43pr's Hyprland setup to **MangoWC** on **Void Linux** — a clean and simple setup focused on practical keybinds, productivity, and easy to customize.

![MangoWC](https://img.shields.io/badge/MangoWC-0.14-8b9aaf?style=for-the-badge&labelColor=101418)
![GitHub repo size](https://img.shields.io/github/repo-size/43PR/dotfiles?style=for-the-badge&labelColor=101418&color=8b9aaf)
[![Discord](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fdiscord.com%2Fapi%2Finvites%2FHQwU9SzHj%3Fwith_counts%3Dtrue&query=%24.approximate_member_count&style=for-the-badge&logo=discord&logoColor=ffffff&label=discord&labelColor=101418&color=7289a8)](https://discord.gg/HQwU9SzHj)
[![YouTube](https://img.shields.io/badge/youtube-subscribe-b05a63?style=for-the-badge&logo=youtube&logoColor=ffffff&labelColor=101418)](https://www.youtube.com/@43PR2)
[![Ko-Fi donate](https://img.shields.io/badge/donate-kofi?style=for-the-badge&logo=ko-fi&logoColor=ffffff&label=ko-fi&labelColor=101418&color=9a6570)](https://ko-fi.com/43pr)

### **[Features](#features)  -  [Keybinds](#keybinds)  -  [Installation](#installation) -  [Updating](#updating)**

### **[⌨️ Guia de atalhos e workflow](docs/ATALHOS.md)**  -  **[🧭 Trocando de máquina — passo a passo](#-trocando-de-máquina--passo-a-passo)**  -  **[Guia de manutenção](#guia-de-manutenção-port-mangowc--void)**

</div>

<img width="1920" height="1080" alt="v1 2 0" src="https://github.com/user-attachments/assets/3b4857bc-285a-473a-924c-be89dab714b9" />

<img width="1920" height="1080" alt="2" src="https://github.com/user-attachments/assets/49dd4dd2-7d4b-450b-8907-73280cfc8b6c" />

Wallpapers: https://wallhaven.cc/user/43pr

## Features

- **Top bar** - Customizing options, vertical bar, styles, calendar, controls for volume and media playback.
- **Settings Menu** — System, network, bluetooth, display, audio, storage, themes, and more.
- **Wallpaper picker & Dynamic Colors** — Custom wallpaper selector with automatic wallpaper-based color generation.
- **Preset Themes** — Default Monochrome, Nord, Tokyo Night, etc, and easily create your own. 
- **App Launcher** — **Rofi** Application search, clipboard history, and opacity control.
- **Fish + Starship** — Starship prompt theme (the login shell is left untouched).
- **Customizable Power Menu** —  Custom power menu. 
- **Notes / To do** —  Custom quick Notes/To-do. 
- **Lock screen** — Quickshell lock (ext-session-lock + PAM via /etc/pam.d/system-auth), replaces Hyprlock.
- **Spotify + Spicetify** — Custom theme based on **text - darkthemer**, (modified).
- **Custom Scripts** — Scripts for workflow and system management.

> All programs: [packages.txt](packages.txt)

### Wallpaper Selector

Just made some tweaks to it. Give it some love: [hyprquickpaper](https://github.com/iamsurjog/hyprquickpaper)

## Keybinds

> Window management lives on **Super**; **Alt is left free for applications** (Alt+arrows = back/forward in browsers, move line in VS Code...).
> **Full guide with descriptions and workflow examples: [docs/ATALHOS.md](docs/ATALHOS.md)** · source: [.config/mango/binds.conf](.config/mango/binds.conf)

| Keybind | Action |
| --- | --- |
| `Super + Shift + Enter` | Terminal (Alacritty) |
| `Super + P` / `Super + V` | App launcher / clipboard history (Rofi) |
| `Super + E` | File manager (Nautilus) |
| `Super + Q` | Close window |
| `Super + ←↑→↓` | Focus window in that direction |
| `Super + Shift + ←↑→↓` | Swap window in that direction |
| `Super + Alt + ←↑→↓` | Resize window |
| `Super + Enter` | Swap focused window with the master |
| `Super + F` / `Super + Shift + M` | Fullscreen / maximize |
| `Super + Space` | Toggle floating |
| `Super + 1..9` | Tab of the current space (home: 1–9, project space: 1–5); pressing the current one goes back |
| `Super + Tab` | Flip between the last two tabs |
| `Super + Ctrl + 1..5` | Space: 1 = home, 2..5 = project spaces (an unused one asks for a folder) |
| `Super + Ctrl + Space` | Space picker by name (also create / rename / close) |
| `Super + Shift + J / K` | Previous (left in the bar) / next (right) space |
| `Super + Ctrl + N` / `Super + Ctrl + W` | New project space (pick a folder) / close the current one if empty |
| `Super + ;` | Jump labels: press the letter shown over a window to focus it |
| `Super + ,` | Find any window of any space by name (rofi) |
| `Super + Backspace` | Previous window, even in another space |
| `Super + .` | Next coding agent waiting for you (its space and terminal) |
| `Super + Alt + F` | Focus mode: only agents and critical notifications pop up |
| `Caps` / `Tab` (kanata) | Tap Esc / Tab; hold Super / arrows layer (`HJKL`). Panic exit: `LCtrl + Space + Esc` |
| `Super + U` / `Super + B` | Scratchpad terminal / Slack (show and hide over any tag) |
| `Super + Alt + R` | Resize mode: arrows (`Shift` = bigger steps), `Esc` or `Enter` leaves |
| `Super + Shift + 1..9` | Move window to a tab of the current space |
| `Super + Ctrl + Shift + 1..5` | Move window to another space |
| `Super + Ctrl + ← →` | Previous / next tab of the space (`+ Shift`: take the window along) |
| `Super + N` / `Super + Shift + N` | Throw window to next / previous tab |
| `Super + T / M / G / S` | Layout: tile / monocle / grid / scroller (`Super + C` cycles) |
| `Alt + Tab` | Overview of all windows |
| `Super + Shift + Z` | Scratchpad |
| `Super + A` | Settings menu |
| `Super + Grave` | Power menu |
| `Super + X` | Notifications |
| `Super + D` | Notes / To-do |
| `Super + Z` | Wheel launcher |
| `Super + W` / `Super + Shift + W` | Wallpaper selector / toggle bar |
| `Super + Escape` | Lock screen (also automatic after 10 min idle) |
| `Super + Shift + O` / `Super + Shift + L` | Opacity / light-dark toggle |
| `Super + L` | Screenshot with flameshot (select + annotate) |
| `Print` / `Shift + Print` | Screenshot fullscreen / area (saved to ~/Pictures and copied) |
| `Super + Alt + O` / `Super + Alt + I` | Pick audio output / input device |
| `Mic mute key` | Mute / unmute every microphone |

> [!note]
>
> **Move and resize windows with Super + left/right mouse drag.**

### Workflow

Each tag has a fixed purpose, so `Super+<n>` always lands in the same place; quick lookups live in scratchpads instead of taking a tag.

| Tag | Purpose | Layout |
| --- | --- | --- |
| 1 | Browser | monocle |
| 2 | Code (VS Code opens here) | center_tile |
| 3 | Chat / e-mail | center_tile |
| 4 | Terminals | scroller |
| 5 | Notes / docs | tile |
| 6–9 | Tasks and prototypes | scroller |

- **Project spaces** (idea from [omarchy-spaces](https://github.com/t4t5/omarchy-spaces)): the table above is the **home** space. `Super+Ctrl+N` opens a space for a project folder, with 5 tabs of its own (scroller), named after the folder; everything in it belongs to that project. `Super+Ctrl+1..5` switches spaces (each comes back on the tab you left), `Super+Ctrl+Space` picks by name. Implemented in `quickshell/Spaces.qml` on top of mango tags (home = 1–9, spaces = 10–29, `tag_num=29`).
- **Quick look:** `Super+B` shows Slack over the current tag, `Super+U` a terminal; the same key hides them. Clicking a Slack notification shows the scratchpad.
- **Many windows:** `Super+;` shows a letter over each window; `Super+Shift+G` keeps a reference window (doc, log, video) on every tag.
- A new window opens on the tab you are on, so a project's browser and editor live in its space.

### What changed from the Hyprland version

| Hyprland                         | MangoWC port                                         |
| -------------------------------- | ---------------------------------------------------- |
| `Quickshell.Hyprland`            | `quickshell/Mango.qml` (reads `mmsg watch all-monitors`) |
| workspaces                       | mango tags (only occupied/active ones are shown)     |
| `hyprctl` monitor config         | `wlr-randr`, saved to `quickshell/state/display.sh` and replayed at login |
| `hyprlock`                       | `quickshell/Lock.qml` (`qs ipc call lock lock`)      |
| `hypr/*.lua`                     | `mango/{config,autostart,binds,rules}.conf`; `mango/colors.conf` is generated by the theme |
| kitty / zsh                      | Alacritty colors (`alacritty/colors.toml`) / fish + starship |
| pacman / yay / systemd           | xbps / runit / elogind (`loginctl`)                  |

Machine-specific settings (monitors, etc.) go in `~/.config/mango/local.conf`, which is optional and not versioned.

---
## Installation

**READ ALL**

Works on **Void Linux** (glibc, runit). One repository reproduces the whole machine: system files, services, user, packages and dotfiles. The installer is idempotent, so it is safe to re-run.

```bash
# on a fresh Void install, logged in as your user (in the wheel group)
sudo xbps-install -Sy git
git clone https://github.com/JoaoVictorRosmaninho/mydotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh            # or: --minimal (desktop shell only), --vur (enable the VUR repo)
```

Then log out, pick **"Mango (D-Bus)"** in tuigreet (`F3`), and run `./check.sh` inside the session. It should report 0 failures.

What `install.sh` does: xbps mirror + nonfree/multilib repos, a full `xbps-install -Syu` (Void does not support partial upgrades), `packages.txt` + `packages-apps.txt`, `system/` files (greetd, login session), runit services, user groups and fish as login shell, symlinks, fish plugins (fisher) and the initial theme. Replaced files are backed up to `~/.config-backups/<date>/`; replaced system files are kept as `<file>.bak-<date>`.

Not automated (do it by hand on a new machine): packages built with `xbps-src` (listed at the end of `packages-apps.txt`), SSH/GPG keys and cloud credentials (never in the repo), and wallpapers (`~/Pictures/Wallpapers`).

> [!important]
> **Do not move or delete the dotfiles repository after installation.**
>
> This setup uses **symbolic links (symlinks)** that point to files inside the cloned repository. If you relocate the repository, run `./install.sh --skip-packages` again to repoint them.

> [!warning]
> **Lock screen recovery:** if Quickshell crashes while the screen is locked, mango keeps the session locked (that is the point of ext-session-lock). Switch to a TTY (`Ctrl+Alt+F2`), log in and run
> `WAYLAND_DISPLAY=wayland-0 qs -d` to bring the shell back, then unlock normally.

---
## 🧭 Trocando de máquina — passo a passo

> Escrito para ser lido daqui a meses, sem lembrar de nada. Siga na ordem.
> Tempo estimado: ~1h (a maior parte é download de pacotes).

### Visão geral em 30 segundos

- **Tudo** fica neste repositório (`~/dotfiles`): configs, lista de pacotes, arquivos de sistema e serviços. O `install.sh` reproduz a máquina; o `check.sh` confirma que deu certo.
- Os arquivos em `~/.config` são **symlinks** para `~/dotfiles/.config`. Editar um é editar o outro.
- **Ficam de fora** do repo, de propósito: chaves SSH e GPG, credenciais da AWS, wallpapers e 7 pacotes compilados com `xbps-src`. A etapa 1 trata disso.
- Stack: **Void Linux** (glibc, runit) + **MangoWC** (compositor) + **Quickshell** (barra, notificações, lock) + **fish/starship**, com login pelo **greetd/tuigreet**.

### Etapa 1 — Na máquina ANTIGA (antes de formatar)

1. **Garanta que o repo está atualizado e enviado:**
   ```bash
   cd ~/dotfiles && ./check.sh      # a última seção ("Repository") deve estar toda ✔
   git status                        # nada pendente
   git push
   ```
2. **Copie para um pendrive ou HD externo** o que não está no repo (é segredo ou é grande demais):
   | O quê | Onde fica | Observação |
   | --- | --- | --- |
   | Chaves SSH | `~/.ssh/` | Sem elas não dá `git push` via SSH |
   | GPG | `~/.gnupg/` | Se você assina commits ou usa `pass` |
   | AWS | `~/.aws/` | Perfis usados pelo `awsp` e pelo prompt |
   | Banco do KeePassXC | onde você salvou o `.kdbx` | |
   | Wallpapers | `~/Pictures/Wallpapers/` | |
   | Dados do Syncthing | `~/.local/state/syncthing/` | Mantém o mesmo *device ID*; senão, readicione o dispositivo nos outros aparelhos |
   | Outros dados | `~/Documentos`, projetos etc. | O que não estiver no Syncthing ou num git remoto |
3. **Anote os pacotes compilados com `xbps-src`.** Eles estão no final do `packages-apps.txt` (cursor, google-chrome, slack-desktop, obsidian, onlyoffice-desktopeditors, dbeaver-ce). O `void-packages` desta máquina fica em `~/voidlinux/void-packages`.

### Etapa 2 — Instalar o Void

1. Baixe a ISO **base glibc x86_64** em <https://voidlinux.org/download/> e grave no pendrive.
2. Boot pelo pendrive, faça login como `root` (senha `voidlinux`) e rode `void-installer`. Esta máquina usava:
   - **UEFI**, com partição EFI em `vfat` montada em `/boot/efi`;
   - **btrfs** na raiz (subvolume `@`), o que permite snapshots com `snapper` / `grub-btrfs`;
   - fonte de instalação: *Network* (já instala os pacotes atualizados);
   - um usuário **comum** (ex.: `joao`) no grupo **`wheel`**, para ter `sudo`.
3. Reinicie e faça login no **TTY** com o seu usuário. Ainda não existe interface gráfica.

### Etapa 3 — Rodar o instalador

1. **Rede:** no cabo, normalmente já funciona (`ping -c1 voidlinux.org`). No Wi-Fi, use `wpa_supplicant`/`wpa_cli` ou ative o `NetworkManager` primeiro (`sudo xbps-install -Sy NetworkManager && sudo ln -s /etc/sv/NetworkManager /var/service/ && nmtui`).
2. **Clonar o repo.** Use HTTPS, porque as chaves SSH ainda não estão na máquina:
   ```bash
   sudo xbps-install -Sy git
   git clone https://github.com/JoaoVictorRosmaninho/mydotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```
3. **Instalar tudo:**
   ```bash
   ./install.sh --vur        # --vur liga o seu repositório VUR (anki-bin); omita se não quiser
   ```
   - Ele vai pedir a senha do `sudo` e confirmações do `xbps` (importar chaves dos repositórios: responda `y`).
   - Ele pode ser rodado de novo quantas vezes precisar. Se der erro de rede no meio, rode de novo.
   - No final aparece uma lista de **Warnings**. Os pacotes "not found" são esperados (os do `xbps-src`).
4. **Restaurar as chaves** copiadas na etapa 1 e voltar o remote para SSH:
   ```bash
   cp -r /caminho/do/pendrive/.ssh ~/ && chmod 700 ~/.ssh && chmod 600 ~/.ssh/id_*
   cp -r /caminho/do/pendrive/.aws ~/        # e .gnupg, se tiver
   git -C ~/dotfiles remote set-url origin git@github.com:JoaoVictorRosmaninho/mydotfiles.git
   ```
5. **Reiniciar:** `sudo reboot`. Isso aplica os grupos novos e sobe o greetd.

### Etapa 4 — Primeiro login

1. No **tuigreet**, aperte **`F3`** e escolha **"Mango (D-Bus)"**. Não use a "Mango" comum: sem D-Bus de sessão, o tray, as notificações e o keyring não funcionam. Ele lembra a escolha nos próximos logins.
2. Abra um terminal (`Super+Shift+Enter`) e verifique:
   ```bash
   cd ~/dotfiles && ./check.sh
   ```
   O objetivo é **0 falhas**. Avisos (`!`) de pacotes do `xbps-src` são normais. Para qualquer `✘`, veja a tabela de problemas abaixo.
3. Copie os wallpapers para `~/Pictures/Wallpapers/` e escolha um com **`Super+W`**. O tema (cores da barra, bordas, terminal, rofi, GTK) segue o wallpaper.

### Etapa 5 — Pacotes fora dos repositórios (xbps-src)

```bash
git clone https://github.com/void-linux/void-packages.git ~/voidlinux/void-packages
cd ~/voidlinux/void-packages
./xbps-src binary-bootstrap
echo XBPS_ALLOW_RESTRICTED=yes >> etc/conf      # chrome, slack etc. são "restricted"
./xbps-src pkg google-chrome && sudo xbps-install -R hostdir/binpkgs/nonfree google-chrome
./xbps-src pkg slack-desktop && sudo xbps-install -R hostdir/binpkgs/nonfree slack-desktop
```
Repita para os outros da lista no final do `packages-apps.txt`. Se algum não tiver template oficial (ex.: `cursor`), ele veio de um template próprio; procure no seu VUR (`github.com/JoaoVictorRosmaninho/VUR`).

### Etapa 6 — Conferência final

- [ ] `./check.sh` sem `✘`
- [ ] Ícones no tray (rede, Syncthing) e `notify-send teste` aparece no canto
- [ ] `Super+Esc` bloqueia, e a senha desbloqueia
- [ ] Prompt do fish mostra o perfil da AWS e a branch do git (`awsp` troca o perfil)
- [ ] Som (`Super+Alt+O` escolhe a saída), compartilhamento de tela numa chamada, screenshot (`Print`)
- [ ] Syncthing sincronizando (<http://127.0.0.1:8384>)

### Se algo der errado

| Sintoma | Causa provável | Solução |
| --- | --- | --- |
| `xbps-install` falha com `unresolvable shlib libQt_6_PRIVATE_API` | Update parcial | `sudo xbps-install -Syu` e rode o `install.sh` de novo |
| Tela preta / sem barra depois do login | Quickshell não subiu | `Ctrl+Alt+F2`, login e veja `~/.cache/quickshell.log`; ou, num terminal do mango, `qs` |
| `check.sh`: "mango has no DBUS_SESSION_BUS_ADDRESS" | Entrou pela sessão "Mango" comum | Logout, `F3`, **"Mango (D-Bus)"** |
| Tray vazio ou notificações não aparecem | Mesmo problema acima, ou o swaync instalado e roubando o D-Bus | Sessão certa; `sudo xbps-remove SwayNotificationCenter` |
| Tela bloqueada e o Quickshell travou | O lock continua por segurança | `Ctrl+Alt+F2` → `export WAYLAND_DISPLAY=wayland-0; qs -d; sleep 2; qs ipc call lock lock`, volte e desbloqueie |
| Sem rede depois do reboot | NetworkManager ativo sem conexão configurada | `nmtui` |
| Atalho não funciona | Script ou comando ausente | `./check.sh` (seção "mango config") e `mango -c ~/.config/mango/config.conf -p` |
| `git push` pede usuário e senha | Remote ainda em HTTPS | Etapa 3, passo 4 |

---

## Updating

If you didn't move the repository/dotfiles folder then run:

```bash
cd dotfiles
git pull
./update.sh
```

Other options: `--dry-run` (preview changes), `--skip-packages`, `--skip-theme`.

Dotfiles are symlinked so, `git pull` updates your live configs directly.

You can check the reminders printed at the end of the run.

> [!tip]
> If any Quickshell (`.qml`) files changed in the pull, run:
>
> ```bash
> ./update.sh --restart-shell
> ```
>
> to restart Quickshell automatically.

> [!note]
> 
> Custom-gpu parts are specific to my hardware.
>
> For issues with the wallpaper picker, you can clear the cache from the Storage page in Settings.




---

## Guia de manutenção (port MangoWC / Void)

Este guia descreve o que foi alterado em relação ao setup original de Hyprland, onde fica cada coisa e como editar manualmente sem quebrar nada.

### Como os arquivos chegam em `~/.config`

O `install.sh` cria **symlinks** de cada arquivo de `~/dotfiles/.config/` para `~/.config/`. Editar qualquer um dos dois caminhos edita o mesmo arquivo. As exceções são os **arquivos gerados**, que são *copiados* uma vez e depois reescritos pelo gerador de tema. Editar esses arquivos à mão não adianta, porque a próxima troca de tema sobrescreve:

| Arquivo gerado (em `~/.config`) | Gerado a partir de |
| --- | --- |
| `mango/colors.conf` | `43pr/templates/mango-colors.conf` |
| `alacritty/colors.toml` | `43pr/templates/alacritty-colors.toml` |
| `rofi/colors.rasi` | `43pr/templates/rofi-colors.rasi` |
| `gtk-3.0/colors.css`, `gtk-4.0/colors.css` | `43pr/templates/gtk-colors.css` |
| `kitty/matugen.conf` | `43pr/templates/kitty.conf` |
| `~/.cache/43pr/quickshell-theme.json` | `43pr/templates/quickshell-theme.json` (cores lidas pelo `Theme.qml`) |

`quickshell/Theme.qml` também é **copiado**, não linkado, porque o script de opacidade edita a cópia em `~/.config`. Para mudar fontes ou tamanhos globais do shell, edite `~/.config/quickshell/Theme.qml`. Para valer numa instalação nova, edite o do repo.

Se você adicionar um arquivo novo ao repo, rode `./update.sh` para criar o symlink.

### Mapa do repositório

#### `.config/mango/`: compositor

| Arquivo | Propósito |
| --- | --- |
| `config.conf` | Arquivo principal: variáveis de ambiente, efeitos (blur, sombras, bordas, opacidade), animações, layouts, teclado e trackpad, gaps. No final ele inclui os outros arquivos com `source=`. |
| `autostart.conf` | Programas iniciados com a sessão: keyring, syncthingtray, agente de polkit (`polkit-gnome`), `nm-applet`, histórico de clipboard (`cliphist`) e a chamada do `autostart.sh`. |
| `autostart.sh` | Inicialização que precisa de ordem: avisa se a sessão não tem D-Bus, exporta o ambiente para o D-Bus, inicia os portais e o PipeWire (o Void não tem units de usuário) se ainda não estiverem rodando, reaplica o layout de monitores salvo, inicia o `awww-daemon` (wallpaper) e o Quickshell (`qs`, com log em `~/.cache/quickshell.log`). |
| `binds.conf` | Todos os atalhos: os seus originais mais os do shell (bloco "Quickshell" no final). |
| `rules.conf` | Regras de janela (`windowrule`) e de layer (`layerrule`), por exemplo a animação do rofi. |
| `colors.conf` | **Gerado** pelo tema. Cores das bordas e do fundo. |
| `local.conf` | Opcional e **fora do git**: ajustes só desta máquina (monitores etc.). Carregado por `source-optional`. |
| `scripts/opacity.sh` | Menu de opacidade (`Super+Shift+O`): edita `focused_opacity`/`unfocused_opacity` no `config.conf`, o `bgAlpha` do `Theme.qml` e o fundo do rofi, e recarrega o mango. |

Caminhos começando com `./` dentro de `source=` são relativos a `~/.config/mango`.

#### `.config/quickshell/`: barra, notificações, menus e lock

| Arquivo | Propósito |
| --- | --- |
| `shell.qml` | Ponto de entrada: instancia todos os componentes abaixo. A primeira linha `//@ pragma UseQApplication` é obrigatória para os menus de clique direito do tray (mudar pragma exige reiniciar o `qs`). |
| `Spaces.qml` | **Novo.** Spaces de projeto sobre as tags do mango: home = tags 1–9, 4 spaces × 5 abas = tags 10–29. Guarda nomes, pastas e a última aba de cada space em `state/spaces.json`; IPC `qs ipc call spaces …` (usado pelos atalhos). Mostrado na barra pelo módulo de tags. |
| `AgentStatus.qml` | **Novo.** Status do Claude Code por space: lê `$XDG_RUNTIME_DIR/agent-status/*.json` (gravados pelo hook `~/.config/agent-status/agent-status`), associa cada sessão ao space pela pasta, pinta o ponto do chip e notifica quando um agente precisa de você ou termina (clique leva ao space). |
| `Mango.qml` | **Novo.** Integração com o mango. Roda `mmsg watch all-monitors` e expõe `monitors`, `focusedMonitor`, `activeClient`, `tagsFor(monitor)`, `viewTag()`, `focusApp(desktopEntry, appName)` e `dispatch()`. Substitui o `Quickshell.Hyprland` do original. |
| `Bar.qml` | Barra superior: módulos, estilos, calendar popup e painel de customização (botão direito no relógio). A fonte é definida em `barFont`, perto do topo. Módulo `mic` (`micC`): clique muta/desmuta **todos** os microfones (`PwNodeType.AudioSource`); fica **vermelho** quando algum app está capturando áudio (`AudioInStream`, ignorando medidores de nível) e cortado quando mutado; botão direito abre o `pavucontrol` na aba de entrada. Módulo `shot` (`shotC`): clique abre o `flameshot gui`, botão direito captura a tela inteira para a área de transferência. O módulo `tray` (componente `trayC`) mostra os ícones da bandeja via `Quickshell.Services.SystemTray`. Clique esquerdo abre o app, o direito abre o menu, o do meio faz a ação secundária. O próprio Quickshell faz o papel de *StatusNotifierWatcher*. |
| `Lock.qml` | **Novo.** Tela de bloqueio (substitui o hyprlock). Wallpaper desfocado, relógio, campo de senha e música tocando. Autentica via PAM em `/etc/pam.d/system-auth`. |
| `Notifications.qml` | Servidor de notificações (substitui o swaync), popups e central de notificações. **Clique** num popup: dispara a ação `default` da notificação (o app abre a conversa/aba certa) e leva até a janela do app (`Mango.focusApp`: troca para a tag e foca); **clique direito** copia o texto. No histórico: clique leva ao app, clique direito copia. |
| `PowerMenu.qml` | Menu de energia: bloquear, desligar, reiniciar, suspender (`loginctl`), sair (`mmsg dispatch quit`), hibernar. |
| `SettingsWindow.qml` | Janela de configurações (`Super+A`). Tamanho, posição (snap), fundo e barra lateral. |
| `SettingsPages/*.qml` | Páginas da janela: System, Audio, Display (via `wlr-randr`), Network (via `nmcli`), Bluetooth, Storage (limpeza do cache do xbps), Power (`powerprofilesctl`), Configs (abre os arquivos no gedit), Themes. |
| `PerspectivePanel.qml` | Container com a animação de abrir/fechar da janela de Settings. `followMouse: false` desliga a inclinação que segue o mouse. |
| `Todo.qml` | Notas / to-do (`Super+D`). |
| `Wheel.qml` | Menu radial de atalhos (`Super+Z`). |
| `VolumeOsd.qml`, `ScreenshotOsd.qml` | Indicadores de volume e preview do screenshot. |
| `Marquee.qml`, `Slider.qml`, `BluetoothState.qml` | Componentes auxiliares: texto rolante da mídia (MPRIS), slider, estado do bluetooth. |
| `Theme.qml` | Cores (lidas de `~/.cache/43pr/quickshell-theme.json`), fontes padrão, raio e duração das animações. **Copiado**, não linkado (veja acima). |
| `hyprquickpaper/` | Seletor de wallpaper (`Super+W`). `config.json` define a pasta (`~/Pictures/Wallpapers/`). `commands.sh` aplica o wallpaper com `awww` e chama o gerador de tema. |
| `imgs/` | Ícones do power menu e foto da página System. |

#### `.config/43pr/`: gerador de tema

| Arquivo | Propósito |
| --- | --- |
| `bin/theme.py` | Gera as cores e escreve os templates. Comandos: `wallpaper <img>`, `preset <nome>`, `default`, `toggle` (claro/escuro), `apply` (re-renderiza), `list`, `status`. |
| `targets.toml` | Lista de "template → arquivo de saída → comando de reload". Os alvos `mango` e `alacritty` foram adicionados; o `hyprlock` foi removido. |
| `templates/` | Templates com `{{cor}}` / `{{cor\|hex8=ff}}`. `mango-colors.conf` e `alacritty-colors.toml` são novos. |
| `themes/*.toml` | Temas prontos (nord, tokyo-night, catppuccin...). |

#### Spaces e agentes (scripts)

| Arquivo | Propósito |
| --- | --- |
| `.config/agent-status/agent-status` | Hook do Claude Code: grava o estado de cada sessão (trabalhando / esperando / terminou / erro). Ligado em `~/.claude/settings.json` pelo `install.sh`, ao lado de hooks de outras ferramentas (Orca), sem mexer neles. |
| `.config/mango/scripts/space-term` | Terminal de um space ligado à sessão tmux `sp-<projeto>` (`Super+Shift+Enter` num space). |
| `.config/mango/scripts/space-template` | Monta um space a partir do `.space.toml` do projeto (aba por aba, esperando as janelas). |

#### `system/`: arquivos fora do `~/.config`

| Arquivo | Propósito |
| --- | --- |
| `wayland-sessions/mango-dbus.desktop` | Entrada **"Mango (D-Bus)"** no greeter: `Exec=dbus-run-session mango`. O `install.sh` copia para `/usr/share/wayland-sessions/`. |
| `greetd/config.toml` | Config do greetd (tuigreet na vt7, `--remember-session`). Vai para `/etc/greetd/config.toml`. |
| `xbps.d/00-repository-main.conf` | Espelho do repositório principal (fastly). Vai para `/etc/xbps.d/`. |
| `xbps.d/vur.conf` | Seu repositório **VUR** (pacotes próprios, ex.: `anki-bin`). Só é instalado com `./install.sh --vur`. |
| `sv/syncthing/` | Serviço runit **feito à mão** (nenhum pacote fornece): roda o Syncthing como o seu usuário. `@USER@` é substituído pelo `install.sh`. Para criar outro serviço próprio, adicione uma pasta em `system/sv/<nome>/` com `run` (e `log/run`) e coloque `<nome>` em `SERVICES_APPS`. |

Para mudar um arquivo de sistema: edite em `system/` e rode `./install.sh --skip-packages`. O arquivo antigo fica salvo como `<arquivo>.bak-<data>`. O `check.sh` avisa quando o sistema diverge do repo.

**Por que essa sessão existe:** a entrada padrão do pacote (`Exec=mango`) inicia o compositor sem um barramento D-Bus de sessão. Cada programa do autostart (`nm-applet`, `syncthingtray`, keyring, polkit...) então faz *autolaunch* do próprio barramento privado. Os ícones de tray, as notificações e o keyring ficam em barramentos diferentes e nunca se encontram. Era esse o problema de "a waybar não encontra o endereço do dbus". Com `dbus-run-session`, a sessão inteira compartilha um único barramento.

#### Outros

| Arquivo | Propósito |
| --- | --- |
| `.config/starship.toml` | Prompt do fish (o seu antigo: AWS, git, linguagens, hora) com `command_timeout = 1500`. |
| `.config/rofi/config.rasi` | Launcher e clipboard (`Super+P`, `Super+V`). O terminal é o alacritty. |
| `.config/alacritty/alacritty.toml` | Config do alacritty (já importa `colors.toml`). `colors.toml` é gerado pelo tema. |
| `.config/fish/` | Config do fish: `config.fish`, funções (`awsp`, `awswho`, `gc`, `gs`, `ll`...), `conf.d/aws-profile.fish`. Os plugins são declarados em `fish_plugins` e instalados pelo **fisher**: os arquivos dos plugins (`fisher.fish`, `replay.fish`) **não** são versionados, porque o fisher os reescreve. Para adicionar um plugin: `fisher install autor/plugin` e commite o `fish_plugins`. `fish_variables` é copiado uma vez (o fish o reescreve). |
| `.config/mango/scripts/` | Além do `opacity.sh`: `change_output_device.py` / `change_input_device.py` (escolher saída/entrada de áudio via rofi, `Super+Alt+O` / `Super+Alt+I`), `screenshot.sh` (flameshot, `Super+L`), `screenshot_2.sh` (grim + swappy), `mangowc_move_window_to_next_previus_tag.sh` (`Super+N`; usa a sintaxe antiga do `mmsg` e está quebrado). |
| `.config/swappy/config` | Editor de screenshot. |
| `.config/xdg-desktop-portal/mango-portals.conf` | Portais para `XDG_CURRENT_DESKTOP=mango`: `wlr` para compartilhar tela, `gtk` para seletor de arquivos. |
| `install.sh` | Reproduz a máquina (veja Installation). `--minimal`, `--skip-packages`, `--vur`. Idempotente. |
| `check.sh` | **Verificação somente leitura**: D-Bus único, notificações, tray, `mango -c ~/.config/mango/config.conf -p`, arquivos e comandos usados nos binds, symlinks, pacotes, serviços, arquivos de sistema, grupos, shell e se o repo está commitado e enviado. O código de saída é o número de falhas. Rode dentro da sessão gráfica. |
| `update.sh` | Após um `git pull`: instala pacotes novos (dos dois arquivos), linka arquivos novos e regenera o tema. `--dry-run`, `--skip-packages`, `--skip-theme`, `--restart-shell`. |
| `packages.txt` | Pacotes do **shell** (mango, quickshell, portais, áudio, fontes...). |
| `packages-apps.txt` | Seus **programas** (sistema base, apps, CLI, desenvolvimento, GPU AMD...). No final estão os que não existem nos repositórios oficiais e precisam ser compilados com `xbps-src`. Ao instalar algo novo que deve fazer parte da máquina, adicione aqui. |

### O que foi alterado fora do repositório

Esses ajustes foram feitos direto no sistema e não são versionados:

| Onde | O quê | Como desfazer |
| --- | --- | --- |
| `/usr/share/wayland-sessions/mango-dbus.desktop`, `/etc/greetd/config.toml`, `/etc/xbps.d/*` | Cópias de `system/` (versionadas; o `install.sh` reinstala) | Restaurar o `.bak-<data>` |
| `~/.claude/settings.json` | Hooks do `agent-status` (7 eventos), adicionados pelo `install.sh` ao lado dos existentes | Remover os grupos cujo comando contém `agent-status` (o `install.sh` deixa um `.bak-<data>`) |
| `~/.local/share/dbus-1/services/org.erikreider.swaync.service` | Impede que o D-Bus reative o swaync, que roubaria as notificações do Quickshell | Apagar o arquivo |
| `/var/service/` (runit) | `NetworkManager` e `power-profiles-daemon` ativados, `dhcpcd` desativado | `sudo rm /var/service/NetworkManager && sudo ln -s /etc/sv/dhcpcd /var/service/` |
| `~/.config/quickshell/state/` | Estado salvo da barra (`bar-state.json`), das janelas e do layout de monitores (`display.sh`) | Apagar o arquivo volta ao padrão |
| `~/.local/state/43pr/state.json` | Tema e wallpaper atuais | — |
| `~/.config-backups/<data>/` | Backups das configs substituídas (waybar, swaync, mango antigo...). Inclui `*-config-git/.git`, o antigo repositório de dentro do `~/.config`, cujo histórico foi incorporado a este repo | Copiar de volta |

### Fluxo do dia a dia

O repositório é a fonte da verdade. Como quase tudo em `~/.config` é symlink, editar `~/.config/mango/binds.conf` edita o arquivo do repo. Depois de qualquer mudança:

```bash
cd ~/dotfiles
./check.sh          # nada quebrou?
git add -A && git commit -m "..." && git push
```

- **Config nova** (de um app que ainda não está no repo): mova a pasta para `~/dotfiles/.config/<app>/` e rode `./install.sh --skip-packages`, que cria os symlinks.
- **Pacote novo** que deve fazer parte da máquina: adicione em `packages-apps.txt` (ou em `packages.txt`, se for do shell).
- **Serviço novo:** adicione em `SERVICES_APPS` no `install.sh`. O `check.sh` lê a mesma lista.
- **Nunca** coloque credenciais no repo (ele é **público**). O `.gitignore` bloqueia os casos conhecidos (`*_accessKeys.csv`, `.ssh`, `.aws`, `.env`...).

### Tarefas comuns

- **Mudar ou adicionar um atalho:** edite `~/.config/mango/binds.conf`. Formato: `bind=MODS,tecla,função,argumento`. Use `spawn` para comandos simples (o `~` é expandido) e `spawn_shell` para comandos com pipe, `&&` ou `$(...)`. Valide com `mango -c ~/.config/mango/config.conf -p` e aplique com `Super+R` (ou `mmsg dispatch reload_config`).
- **Configurar monitores de forma fixa:** crie `~/.config/mango/local.conf`, ou use Settings → Display, que salva em `~/.config/quickshell/state/display.sh` e é reaplicado no login.
- **Trocar a fonte da barra:** em `Bar.qml`, mude `readonly property string barFont`. Para ver as Nerd Fonts instaladas: `fc-list : family | grep -i "nerd font"`.
- **Tamanho e altura da barra:** botão direito no relógio abre o painel de customização (posição, estilo, espessura, escala, módulos). Os padrões ficam no `JsonAdapter` no topo de `Bar.qml`.
- **Mudar a cor de alguma coisa:** edite o template em `43pr/templates/` e rode `python3 ~/.config/43pr/bin/theme.py apply`.
- **Adicionar um programa ao autostart:** linha `exec-once = comando` em `autostart.conf`. Se depender de ordem (D-Bus, áudio), coloque no `autostart.sh`.
- **Voltar ao waybar + swaync:** apague o override do D-Bus (tabela acima) e troque, no fim do `autostart.sh`, o `qs` por `waybar &` e `swaync &`.

### Depuração

- **Log do Quickshell:** `qs log` (instância atual) ou `~/.cache/quickshell.log`.
- **Reiniciar o shell:** `qs kill; setsid qs >~/.cache/quickshell.log 2>&1 &`.
- **Testar o QML direto do repo:** `qs -p ~/dotfiles/.config/quickshell`.
- **Validar a config do mango:** `mango -c ~/.config/mango/config.conf -p` (o `-c` precisa vir **antes** do `-p`; na ordem inversa ele valida a config padrão e sempre diz que está tudo certo). A config atual não tem nenhum erro nem conflito de atalho.
- **D-Bus da sessão:** `pgrep -a dbus-daemon | grep -c -- --session` deve dar **1** (fora o do at-spi, que tem `--config-file`). Se der mais, você entrou pela sessão "Mango" comum em vez de "Mango (D-Bus)". Também dá para comparar o barramento de dois processos com `tr '\0' '\n' < /proc/$(pgrep -xo qs)/environ | grep DBUS`.
- **Ícone faltando no tray:** o app precisa suportar StatusNotifierItem (AppIndicator). O `nm-applet` precisa do `--indicator`. Apps que só implementam o tray antigo do X11 (XEmbed) não aparecem.
- **Quem é o servidor de notificações:** `dbus-send --session --print-reply --dest=org.freedesktop.Notifications /org/freedesktop/Notifications org.freedesktop.Notifications.GetServerInformation`. Deve responder "quickshell".
- **Chamar o shell pela linha de comando:** `qs ipc show` lista os alvos. Ex.: `qs ipc call settings toggle`, `qs ipc call lock lock`.

### Armadilhas conhecidas

- **Hot reload e `sed -i`:** o Quickshell recarrega sozinho quando um `.qml` muda, mas não percebe edições feitas com `sed -i`, porque ele troca o arquivo por trás do symlink. Use um editor normal, ou reinicie o `qs` depois.
- **`qs ipc call <alvo> show` não chama a função `show`:** a CLI interpreta `show` como o subcomando de listar funções. Use `toggle`, ou funções como `sound` e `network`.
- **Void não aceita update parcial:** se um `xbps-install` falhar com `unresolvable shlib libQt_6_PRIVATE_API`, rode antes `sudo xbps-install -Su`.
- **Lock screen e travamentos:** se o Quickshell cair com a tela bloqueada, o mango mantém a sessão bloqueada. A recuperação via TTY está descrita na seção Installation.
- **Hot reload pode derrubar o Quickshell:** com `//@ pragma UseQApplication` (necessário para os menus do tray), um recarregamento automático depois de editar um `.qml` às vezes causa um crash. Ele reinicia sozinho (`Quickshell has been restarted` no log); se algo ficar estranho, `qs kill; setsid qs &`.
- **Janelas do Quickshell que param de abrir** (menu de energia, Settings, notas): acontece quando o monitor some por completo (desligado no botão, standby próprio, cabo re-plugado, jogo trocando o modo de vídeo). O `shell.qml` recria essas janelas sozinho quando a lista de telas muda; para forçar à mão: `qs ipc call shell recreate`. Sinal no log: `There are no outputs - creating placeholder screen`.
- **O Quickshell herda o ambiente de quem o inicia.** Tudo o que ele abre (terminais, tmux dos spaces) recebe esse ambiente: iniciado de um bash, os terminais abrem em bash. Para reiniciá-lo com o ambiente da sessão, peça ao mango: `qs kill; mmsg dispatch 'spawn_shell,qs > "$HOME/.cache/quickshell.log" 2>&1'`. (O `space-term` já usa o shell de login do `/etc/passwd`, então o tmux dos spaces fica em fish de qualquer forma.)
- **Nunca reinicie o Quickshell com a tela bloqueada** (`qs kill` com o lock ativo, inclusive o automático do swayidle): o mango mantém a sessão bloqueada sem ninguém para pedir a senha. Para recuperar, suba o `qs` de novo e rode `qs ipc call lock lock`; aí a tela de senha volta.
- **`view_current_to_back`:** pedir a tag em que você já está leva à anterior. Em scripts, só chame `view,<n>` se `<n>` for diferente da tag atual.
- **Pastas de imagem:** wallpapers e screenshots usam `~/Pictures`, não `~/Imagens`. Para mudar, edite `hyprquickpaper/config.json` e os binds de `Print` em `binds.conf`.
