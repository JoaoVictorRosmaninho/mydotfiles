# Guia de atalhos e workflow — MangoWC + Quickshell

> Fonte da verdade: [`.config/mango/binds.conf`](../.config/mango/binds.conf). Se um atalho aqui divergir de lá, vale o arquivo.
> Depois de editar o `binds.conf`: `Super+R` recarrega e `mango -c ~/.config/mango/config.conf -p` valida (o `-c` tem que vir antes do `-p`).

## Conceitos em 1 minuto

- **`Super`** (a tecla Windows) comanda o gerenciador de janelas. **`Alt` fica livre para os apps** (voltar/avançar no navegador, mover linha no VS Code...). A exceção é o `Alt+Tab`.
- **Spaces** são contextos de trabalho. O **home** é o space do dia a dia: 9 abas (tags), cada uma com **propósito fixo** e **layout próprio** (veja [o mapa](#o-mapa-de-tags)). Cada **projeto** ganha um space próprio, com o nome da pasta e **5 abas** só dele: **tudo o que está num space é do mesmo trabalho** (editor, terminais, navegador daquele projeto). São até 4 spaces de projeto.
- **Abas** são as "áreas de trabalho" dentro do space atual. A barra mostra o **nome do space** e só as abas dele que têm janelas.
- **Layouts** decidem como as janelas se organizam: `tile` (principal + pilha), `center_tile` (principal no centro), `monocle` (uma por vez, tela cheia), `scroller` (colunas lado a lado, roláveis), `grid`.
- **Scratchpad** é uma janela que **aparece por cima de qualquer tag** com uma tecla e **some** com a mesma tecla. Serve para consultas rápidas sem perder o lugar.
- **Janela principal (master)** é a maior do layout. `Super+Enter` troca a janela focada com ela.

Notação: `Super+Shift+N` = segurar Super e Shift e apertar N. `←↑→↓` = setas.

---

## Atalhos

### Abrir coisas

| Atalho | O que faz |
| --- | --- |
| `Super+Shift+Enter` | Abre um terminal. **Num space de projeto**, é um terminal da sessão tmux do projeto, na pasta dele (fechar o terminal não mata o que roda); no home, um terminal comum |
| `Super+P` | Lançador de aplicativos (rofi). Apertar de novo fecha |
| `Super+V` | Histórico da área de transferência: escolha um item e ele volta a ser o "copiado" |
| `Super+E` | Gerenciador de arquivos (Nautilus) |
| `Super+Alt+O` | Escolher a **saída** de áudio (fone, caixa, HDMI) |
| `Super+Alt+I` | Escolher a **entrada** de áudio (microfone do headset, da webcam) |

### Scratchpads (aparecem e somem por cima de tudo)

| Atalho | O que faz |
| --- | --- |
| `Super+U` | Terminal suspenso. Se não existir, abre um; apertar de novo esconde. A sessão dele continua viva escondida |
| `Super+B` | Slack suspenso. Clicar numa notificação do Slack também o mostra |
| `Super+I` | Minimiza a janela focada (ela vai para o "scratchpad genérico") |
| `Super+Shift+Z` | Mostra ou esconde, uma por vez e flutuando, as janelas minimizadas |
| `Super+Shift+I` | Restaura as minimizadas para o lugar delas no layout |

### Foco: ir até uma janela

| Atalho | O que faz |
| --- | --- |
| `Super+←↑→↓` | Foca a janela naquela direção |
| `Super+K` / `Super+J` | Próxima / anterior janela da pilha (em ordem) |
| `Super+;` | **Rótulos de salto**: aparece uma letra sobre cada janela; aperte a letra para ir direto nela |
| `Alt+Tab` | **Overview**: mostra as janelas de todas as tags lado a lado; clique para ir |
| `Super+,` | **Achar janela**: lista as janelas de **todos os spaces** no rofi (`space › aba    app — título`); digite qualquer pedaço e `Enter` leva até ela |
| `Super+Backspace` | Volta para a **janela anterior**, mesmo que esteja em outro space (aperte de novo para voltar) |
| `Super+.` | Vai para o **próximo agente que precisa de você** e foca o terminal dele (veja [Coordenando vários projetos](#coordenando-vários-projetos)) |

### Mover e redimensionar janelas

| Atalho | O que faz |
| --- | --- |
| `Super+Shift+←↑→↓` | Troca a janela de lugar com a vizinha naquela direção |
| `Super+Enter` | Troca a janela focada com a principal (master) |
| `Super+Alt+←↑→↓` | Redimensiona em passos de 50 px |
| `Super+Alt+R` | **Modo de redimensionar**: depois só as setas (40 px; com `Shift`, 160 px). `Esc` ou `Enter` sai do modo |
| `Super` + arrastar com botão **esquerdo** | Move a janela. Uma janela do tiling solta sobre outra **troca de lugar** com ela; uma flutuante vai para onde você soltar |
| `Super` + arrastar com botão **direito** | Redimensiona a janela |

### Estado da janela

| Atalho | O que faz |
| --- | --- |
| `Super+Q` | Fecha a janela |
| `Super+F` | Tela cheia de verdade (cobre a barra) |
| `Super+Shift+F` | "Tela cheia falsa": o app *acha* que está em tela cheia (vídeo, apresentação), mas continua no tamanho do tiling |
| `Super+Shift+M` | Maximiza (ocupa a área toda, mas a barra continua visível) |
| `Super+Space` | Alterna entre flutuante e tiling |
| `Super+O` | **Sobreposição**: a janela fica sempre por cima das outras (bom para uma calculadora, um vídeo ou um log) |
| `Super+Shift+G` | **Global**: a janela aparece em **todas** as tags (bom para uma doc de referência) |

### Spaces

| Atalho | O que faz |
| --- | --- |
| `Super+Ctrl+1` | Vai para o **home** |
| `Super+Ctrl+2..5` | Vai para o space de projeto 1..4, **na aba em que você estava nele**. Se ainda não existir, pede a pasta e cria |
| `Super+Ctrl+Space` | **Seletor por nome**: lista os spaces (com quantas janelas cada um tem), e também criar, renomear e fechar |
| `Super+Shift+J` / `K` | Space anterior (à esquerda na barra) / próximo (à direita) |
| `Super+Ctrl+N` | **Novo space**: escolha a pasta do projeto (rofi com as suas pastas recentes); ele nasce com um terminal nela e com o nome dela |
| `Super+Ctrl+W` | Fecha o space atual (**só se estiver vazio**: nunca fecha janelas) |

### Abas: navegar (dentro do space)

| Atalho | O que faz |
| --- | --- |
| `Super+1..9` | Vai para a aba (no home, 1–9; num projeto, 1–5). **Apertar a aba em que você já está volta para a anterior** |
| `Super+Tab` | Alterna entre as **duas últimas abas** usadas, mesmo se forem de spaces diferentes |
| `Super+Ctrl+←` / `→` | Aba anterior / próxima do space |
| `Super` + rolar o mouse | Aba anterior / próxima, pulando as vazias (atravessa spaces) |

### Abas: mover janelas

| Atalho | O que faz |
| --- | --- |
| `Super+Shift+1..9` | Move a janela para a aba do space atual e vai junto |
| `Super+Ctrl+Shift+←` / `→` | Move a janela para a aba anterior / próxima e vai junto |
| `Super+N` / `Super+Shift+N` | Mesma coisa: joga a janela para a próxima / anterior aba |
| `Super+Ctrl+Shift+1..5` | Leva a janela para **outro space** (1 = home), na última aba usada nele, e vai junto |


### Layouts

| Atalho | O que faz |
| --- | --- |
| `Super+T` | `tile`: principal à esquerda, as outras empilhadas à direita |
| `Super+M` | `monocle`: uma janela por vez, ocupando tudo (`Super+K/J` troca) |
| `Super+G` | `grid`: todas em grade |
| `Super+S` | `scroller`: colunas lado a lado; as que não cabem ficam à direita, roláveis |
| `Super+C` | Cicla entre os layouts |
| `Super+Shift+X` | No scroller: cicla a largura da coluna focada entre 1/3, 1/2, 2/3 e tela cheia |
| `Super+Shift+E` | No scroller: coluna focada em largura total |
| `Super+Ctrl+X` / `Super+Ctrl+Z` | Aumenta / diminui o espaçamento (gaps) |
| `Super+Ctrl+R` | Liga/desliga os gaps |

> A mudança de layout vale só para a tag atual. O layout de cada tag ao iniciar está no [mapa](#o-mapa-de-tags).

### Shell (barra, menus, sessão)

| Atalho | O que faz |
| --- | --- |
| `Super+A` | Configurações (sistema, áudio, monitor, rede, temas...) |
| `Super+X` | Central de notificações |
| `Super+Alt+F` | **Modo foco**: só agentes e alertas críticos aparecem; o resto vai quieto para a central |
| `Super+D` | Notas / to-do **do space atual** (cada projeto tem a sua lista; a do home é a geral) |
| `Super+Z` | Menu radial de atalhos |
| `Super+W` | Seletor de wallpaper (as cores do sistema acompanham o wallpaper) |
| `Super+Shift+W` | Esconde/mostra a barra |
| `Super+Shift+O` | Opacidade das janelas e da barra |
| `Super+Shift+L` | Alterna tema claro/escuro |
| `Super+Grave` (`` ` ``) | Menu de energia (bloquear, desligar, reiniciar, suspender, sair) |
| `Super+Escape` | Bloqueia a tela |
| `Super+R` | Recarrega a configuração do mango |
| `Super+Shift+Q` | Sai da sessão |

> Inatividade: a tela **bloqueia sozinha aos 10 min** e **apaga aos 15 min** (volta com qualquer tecla). Isso **não acontece** enquanto a janela em foco estiver em **tela cheia** ou for um **jogo do Steam** (mesmo em janela, mesmo jogando só com controle), nem enquanto um app pedir para manter a tela ligada (vídeo, chamadas). Ela também bloqueia antes de suspender.

### Screenshots

| Atalho | O que faz |
| --- | --- |
| `Super+L` | **flameshot**: selecione uma área, anote (setas, texto, blur) e salve ou copie |
| `Print` | Tela inteira: salva em `~/Pictures`, copia e mostra uma prévia |
| `Shift+Print` | Seleciona uma área: salva, copia e mostra uma prévia |

### Teclas de mídia

| Tecla | O que faz |
| --- | --- |
| Volume `+` / `−` / mudo | Volume da saída padrão (o indicador do Quickshell aparece) |
| Microfone mudo | Muta/desmuta **todos** os microfones (o mesmo que o botão da barra) |
| Play / próxima / anterior | Controla o player ativo (Spotify, YouTube no navegador...) |
| Brilho `+` / `−` | Brilho do monitor externo via DDC/CI (`ddcutil`) |

### Mouse na barra superior

| Onde | Clique esquerdo | Outros |
| --- | --- | --- |
| Chips dos spaces (`home · ces · …`) | Vai para o space | Direito: seletor de spaces. O atual mostra a branch do git e `±N` arquivos alterados; o ponto colorido é o status do Claude Code ali (veja [Coordenando vários projetos](#coordenando-vários-projetos)) |
| Abas (números) | Vai para a aba | Rolar: aba anterior/próxima |
| Título da janela | — | — |
| Relógio | Calendário | Direito: customizar a barra (posição, estilo, módulos) |
| Mídia (texto rolando) | Play/pause | Direito: próxima · Meio: anterior |
| Ícones do tray | Abre o app | Direito: menu do app · Meio: ação secundária |
| Microfone | Muta/desmuta todos (fica **vermelho** quando algum app está usando, cortado quando mudo) | Direito: `pavucontrol` na aba de entrada |
| Volume | Configurações de áudio | Direito: mudo · Rolar: volume |
| Rede | Configurações de rede | — |
| Notificações (sino) | Central de notificações | Direito: modo foco (vira um alvo com o número de notificações seguradas) |
| Câmera (screenshot) | flameshot | Direito: tela inteira direto para a área de transferência |
| Wallpaper | Seletor de wallpaper | — |
| Energia | Menu de energia | — |

**Notificações:** clicar no popup leva ao app que a enviou (e, se o app suportar, à conversa ou aba certa); o botão direito copia o texto. Na central (`Super+X`) vale o mesmo.

---

## O mapa de tags

**Home** (`Super+Ctrl+1`):

| Aba | Propósito | Layout inicial |
| --- | --- | --- |
| **1** | Navegador | `monocle` |
| **2** | Código | `center_tile` |
| **3** | Chat e e-mail (o Slack mora no scratchpad `Super+B`) | `center_tile` |
| **4** | Terminais | `scroller` |
| **5** | Notas e docs | `tile` |
| **6–9** | Coisas avulsas | `scroller` |

**Spaces de projeto** (`Super+Ctrl+2..5`): 5 abas, todas em `scroller`. Sugestão de uso, que não é imposta: aba 1 o editor, aba 2 os terminais, aba 3 o navegador do projeto (docs, localhost), 4 e 5 livres.

> Por baixo, os spaces são tags do mango: home = tags 1–9; o space 1 = tags 10–14, o 2 = 15–19, o 3 = 20–24, o 4 = 25–29. As janelas pertencem às tags, então nada se perde se o Quickshell reiniciar; os nomes e pastas dos spaces ficam em `~/.config/quickshell/state/spaces.json`.

Por que esses layouts:
- **`monocle` no navegador:** uma janela grande; quem navega são as abas.
- **`center_tile` no código e no chat:** no ultrawide, uma janela sozinha fica **centralizada** com largura confortável, em vez de esticada em 2560 px. Duas janelas ficam lado a lado; três ou mais deixam a principal no meio.
- **`scroller` nos terminais e nas tasks:** cada janela nova vira uma coluna (metade da tela por padrão). Cabem 2 ou 3 lado a lado, e o resto fica à direita, alcançável com `Super+←/→`.

> Uma janela nova sempre abre na aba em que você está. Por isso o navegador e o editor de um projeto vivem dentro do space dele.

---

## Coordenando vários projetos

### Status dos agentes na barra

Cada chip de space tem um ponto com o estado do **Claude Code** que roda na pasta daquele projeto:

| Ponto | Significa |
| --- | --- |
| 🔴 piscando | **Esperando você**: pediu permissão ou fez uma pergunta |
| 🔴 fixo | Parou com erro |
| cor de destaque | Trabalhando |
| 🟢 | Terminou. Some quando você visita o space |
| (sem ponto) | Nenhum agente ali, ou você já viu o resultado |

Quando um agente **precisa de você** (em qualquer space) ou **termina num space em que você não está**, chega uma notificação ("Claude precisa de você · ces"). **Clique nela para ir direto ao space.** Uma sessão fora da pasta de qualquer space conta como home.

Como funciona: hooks do Claude Code (em `~/.claude/settings.json`, instalados pelo `install.sh`) chamam `~/.config/agent-status/agent-status`, que grava o estado de cada sessão em `$XDG_RUNTIME_DIR/agent-status/`; o `AgentStatus.qml` lê e decide o space pela pasta. Vale para o Claude Code no terminal e na extensão do VS Code **local**; dentro de um Dev Container o agente roda no container e não chega aqui.

### Ir até quem precisa de você

`Super+.` vai para o próximo agente que pede atenção, nesta ordem: **esperando você** → **com erro** → **terminou e você ainda não viu**; entre iguais, o que espera há mais tempo, e outros spaces antes do atual. Ele troca de space e foca o terminal do Claude (reconhecido pelo título, que começa com `✳` ou um spinner). Apertar de novo vai ao próximo. Se ninguém precisa de você, aparece um aviso rápido.

Junto com `Super+Backspace` (volta para a janela anterior, em qualquer space) dá para atender um agente e voltar ao que fazia sem procurar nada: `Super+.`, responde, `Super+Backspace`.

### Modo foco

`Super+Alt+F` (ou clique direito no sino): enquanto ligado, **só notificações dos agentes e alertas críticos** aparecem. As outras (Slack, e-mail, navegador...) vão direto para a central, sem popup, e o sino vira um alvo com quantas foram seguradas. Ao desligar, um resumo diz quantas foram e de quais apps. Não para o som nem fecha nada; o "não perturbe" da central continua existindo para silenciar tudo.

### Terminais que sobrevivem (tmux por space)

Num space de projeto, `Super+Shift+Enter` abre um terminal ligado à sessão tmux `sp-<projeto>`. Cada terminal novo é uma janela nova dessa sessão, na pasta do projeto.

- **Fechou o terminal sem querer?** O que rodava continua vivo. O próximo `Super+Shift+Enter` naquele space reencontra tudo; `prefix w` lista as janelas da sessão.
- Para encerrar de verdade um shell: `exit` dentro dele.
- No home, `Super+Shift+Enter` abre um terminal comum.

### Notas por projeto

`Super+D` abre as notas **do space atual**: cada projeto tem a sua lista (guardada pela pasta, então sobrevive a fechar e recriar o space). O home tem a lista geral.

### Molde do projeto (`.space.toml`)

Coloque um `.space.toml` na raiz do projeto para o space já nascer montado. Ele é usado ao criar o space (`Super+Ctrl+N`) e pode ser reaplicado pelo seletor (`Super+Ctrl+Space` → **▶ abrir o molde**). Sem molde, o space nasce com um terminal.

```toml
# ~/projects/ces/.space.toml — até 5 abas, na ordem; toda chave é opcional
[[tab]]                              # aba 1: editor
run = ["code ."]

[[tab]]                              # aba 2: terminais (janelas tmux do projeto)
terminals = ["make dev", ""]         # "" = só um shell

[[tab]]                              # aba 3: navegador do projeto
urls = ["http://localhost:8082"]
```

O molde vai para cada aba, abre o que ela pede e **espera as janelas aparecerem** antes de seguir, para nada cair na aba errada; no fim, volta para a aba 1. Se algo não abrir em 20 s, chega uma notificação.

---

## Exemplos de uso

### 1. Começar o dia

1. `Super+1`: o navegador. `Super+2`: o VS Code. Cada um já está no seu lugar.
2. `Super+B`: dá uma olhada no Slack. `Super+B` de novo esconde.
3. `Super+4`: abra 2 ou 3 terminais (`Super+Shift+Enter`). No scroller eles ficam em colunas; `Super+←/→` passa de um para o outro.

### 2. Começar a trabalhar num projeto (ou num protótipo)

1. `Super+Ctrl+N`: escolha a pasta do projeto no rofi (as recentes do `zoxide` e as de `~/projects`). Você cai no space novo, com o nome da pasta na barra e um terminal já nela.
2. Monte o contexto: `Super+1` e abra o editor (`code .` no terminal); `Super+2` e abra mais terminais (`Super+Shift+Enter`, que ficam na sessão tmux do projeto); `Super+3` e abra o navegador do projeto. Tudo isso é **só desse projeto**. Se for montar sempre igual, escreva um [`.space.toml`](#molde-do-projeto-spacetoml) e o space nasce pronto.
3. Deixe um agente trabalhando (Claude Code no terminal do projeto) e vá para outro space: o chip dele avisa quando ele precisar de você ou terminar.
4. Ajuste as colunas do scroller: foque uma e use `Super+Shift+X` até ficar 1/3, 1/2 ou 2/3. Para uma coluna ocupar tudo por um momento, `Super+Shift+E`.
5. Outro projeto em paralelo? `Super+Ctrl+N` de novo. Para alternar entre eles: `Super+Ctrl+2` / `Super+Ctrl+3` (cada um volta na aba em que você estava), ou `Super+Shift+J/K`, ou `Super+Ctrl+Space` para escolher pelo nome.
6. Terminou o projeto: feche as janelas dele (`Super+Q`) e feche o space (`Super+Ctrl+W`). O home e os outros spaces não são afetados.

### 3. Interrupção sem perder o lugar

- Chegou uma mensagem: `Super+B`, responde, `Super+B`. Você continua exatamente onde estava.
- Um comando rápido (`git status`, `docker ps`): `Super+U`, digita, `Super+U`. O terminal suspenso guarda o histórico e o diretório.
- Uma notificação importante: clique nela e você vai direto ao app; `Super+Backspace` (ou `Super+Tab`) te traz de volta.
- Um agente pediu algo: `Super+.`, responda, `Super+Backspace`.
- Vai entrar em concentração: `Super+Alt+F`. Só os agentes interrompem; quando desligar, o resumo diz o que chegou.

### 4. Muitas janelas na tela

- Em vez de ciclar com `Super+K` várias vezes: `Super+;` e a letra da janela.
- Perdeu uma janela em algum space: `Super+,` e digite um pedaço do nome (`slack`, `ces`, o título da aba...). `Alt+Tab` mostra todas visualmente.
- Uma doc ou um log que você quer ver em todas as tags: foque e aperte `Super+Shift+G`. Para tirar, `Super+Shift+G` de novo.
- Um vídeo ou uma calculadora sempre por cima: `Super+O`.

### 5. Comparar duas coisas lado a lado

1. Leve as duas janelas para a mesma tag (`Super+Shift+<n>` em cada uma).
2. `Super+T` (tile) para metade/metade, ou `Super+S` (scroller) e `Super+Shift+X` para escolher a proporção.
3. Para inverter os lados: `Super+Shift+←` ou `→`.
4. Ajuste fino da divisão: `Super+Alt+R`, depois as setas, depois `Esc`.

### 6. Reunião ou apresentação

- O microfone na barra fica **vermelho** quando o app de chamada está usando. Clique para mutar **todos** os microfones; ele fica cortado.
- Compartilhar a tela funciona pelo portal do navegador (escolha a tela ou a janela).
- Apresentar sem perder a barra: `Super+Shift+F` (tela cheia falsa). Tela cheia de verdade: `Super+F`.
- Apps que pedem para manter a tela ligada (players de vídeo, a maioria das chamadas no navegador) adiam o bloqueio automático. Se o seu não pedir, bloqueie e desbloqueie normalmente ou mexa o mouse.

---

## Teclado: Caps Lock e Tab (kanata)

O [kanata](https://github.com/jtroo/kanata) remapeia duas teclas para os atalhos ficarem na fileira do meio (config: `~/.config/kanata/kanata.kbd`, iniciado pelo `autostart.sh`):

| Tecla | Toque | Segurando |
| --- | --- | --- |
| `Caps Lock` | `Esc` | `Super` — `Caps+J/K`, `Caps+Enter`, `Caps+.`... sem esticar o polegar |
| `Tab` | `Tab` | Camada de navegação: `H J K L` = setas, `Y`/`O` = Home/End, `U`/`I` = PgUp/PgDn, `Backspace` = Delete |

- O `Tab` só vira navegação se você **apertar e soltar outra tecla enquanto o segura**; digitar rápido "Tab e uma letra" continua dando Tab.
- Combina com o resto: `Tab+H/L` move o cursor no editor, `Tab+J/K` rola listas; `Super+setas` vira `Caps+Tab+H/J/K/L`.
- **Saída de emergência:** se o teclado ficar estranho, segure `Ctrl esquerdo + Espaço + Esc`: o kanata fecha e o teclado volta ao normal. Para religar: `kanata -c ~/.config/kanata/kanata.kbd &` (ou saia e entre na sessão).
- Mudou o arquivo? `kanata -c ~/.config/kanata/kanata.kbd --check` e depois `pkill -x kanata; kanata -c ~/.config/kanata/kanata.kbd &`.

## tmux (dentro do terminal)

> Fonte da verdade: [`.config/tmux/tmux.conf`](../.config/tmux/tmux.conf). Depois de editar: `prefix r` recarrega.

**Prefix** = `Ctrl+Space`: aperte, solte, e só então aperte a tecla do comando (`prefix -` = `Ctrl+Space`, solta, `-`). O que se usa toda hora dispensa o prefix e vai no `Alt`, que o Mango deixa livre. Para mandar um `Ctrl+Space` ao programa, aperte o prefix duas vezes.

| Atalho | O que faz |
| --- | --- |
| `Alt+h` / `j` / `k` / `l` | Foco no pane à esquerda / abaixo / acima / à direita |
| `Alt+z` | Zoom no pane atual (de novo desfaz) |
| `Alt+1` … `Alt+5` | Vai para a janela 1 a 5 |
| `prefix \` (ou `prefix \|`) | Divide lado a lado |
| `prefix -` | Terminal embaixo com 30% da altura (editor fica com 70%) |
| `prefix _` | Divide embaixo, metade da altura |
| `prefix c` | Nova janela na pasta atual |
| `prefix H` / `J` / `K` / `L` | Redimensiona; dá para repetir a letra sem repetir o prefix |
| `prefix g` | lazygit flutuante na pasta atual |
| `prefix t` | Shell flutuante descartável |
| `prefix [` | Modo cópia: `v` seleciona, `Ctrl+v` bloco, `y` copia para a área de transferência |
| `prefix f` | **Ir para projeto/sessão**: fzf com as sessões abertas (`●`) e as pastas (zoxide, `~/projects`, `~/Labs`). Escolher uma pasta cria a sessão dela, ou reaproveita a do space (`sp-<projeto>`) |
| `prefix N` | Nova sessão com nome, na pasta atual |
| `prefix s` | Lista sessões e janelas (`Enter` vai, `x` fecha) |
| `prefix Tab` | Última sessão (vai e volta) |
| `prefix (` / `prefix )` | Sessão anterior / próxima |
| `prefix X` | Fecha a sessão atual (pede confirmação) e vai para a anterior |
| `prefix d` | Desanexa (a sessão continua viva; volta com `tmux a`) |
| `prefix r` | Recarrega o `tmux.conf` |

**Um terminal para tudo:** num terminal qualquer, `prefix f`, digite um pedaço do nome do projeto e `Enter`; o mesmo terminal passa a mostrar aquele projeto. `prefix Tab` volta ao anterior. Fora do tmux, rodar `~/.config/tmux/sessionizer` faz o mesmo e já entra no tmux. Como as sessões dos spaces são reaproveitadas, as janelas que você abre assim aparecem também nos terminais do space (e vice-versa).

Splits, janelas e popups abrem na pasta do pane atual. No layout ABNT2, `\` e `-` não precisam de Shift.

---

## Zed (editor)

> Fonte da verdade: [`.config/zed/keymap.json`](../.config/zed/keymap.json) e [`.config/zed/settings.json`](../.config/zed/settings.json). O Zed recarrega sozinho ao salvar.

O Zed está minimalista: a barra de abas fica escondida, mas **os arquivos abertos continuam lá**. O preview tab está desligado (`"preview_tabs": { "enabled": false }`), então abrir um arquivo não fecha o anterior. O modo vim está **desligado** (`"vim_mode": false`): o editor funciona como um editor comum.

| Atalho | O que faz |
| --- | --- |
| `Ctrl+j` | Abre ou fecha o terminal. Funciona também de dentro dele, para voltar ao código |
| `Ctrl+Tab` | Alterna entre os arquivos abertos: segure o Ctrl e aperte Tab para avançar, como o `Alt+Tab` |
| `Ctrl+o` / `Ctrl+i` | Volta / avança no histórico de saltos (substitui o `Ctrl+Alt+-` / `Ctrl+Alt+Shift+-`) |
| `Ctrl+p` | Abre qualquer arquivo do projeto; os recentes aparecem primeiro |
| `Alt+h` / `Alt+l` | Arquivo aberto anterior / seguinte |
| `Ctrl+w` | Fecha o arquivo atual |
| `Ctrl+Enter` / `Ctrl+Shift+Enter` | Linha nova abaixo / acima, de qualquer ponto da linha |

**Código (sem teclas F, para o teclado 65%):** tudo no `Alt`.

| Atalho | O que faz | Equivale a |
| --- | --- | --- |
| `Alt+d` | Vai para a **definição** (`Ctrl+o` volta) | `F12` |
| `Alt+Shift+d` | Vai para a definição do **tipo** | `Ctrl+F12` |
| `Alt+i` | Vai para a **implementação** (interfaces em Go) | `Shift+F12` |
| `Alt+r` | Todas as **referências** | `Alt+Shift+F12` |
| `Alt+n` | **Renomeia** o símbolo no projeto todo | `F2` |
| `Alt+k` | Documentação / tipo do símbolo (hover) | `Ctrl+k Ctrl+i` |
| `Alt+e` / `Alt+Shift+e` | Próximo / anterior **erro ou aviso** | `F8` / `Shift+F8` |
| `Alt+c` | Comenta / descomenta a linha ou seleção | `Ctrl+/` (no ABNT2 a `/` é AltGr+Q) |

No dia a dia: `Ctrl+o`/`Ctrl+i` e `Ctrl+Tab` resolvem quase tudo; `Ctrl+p` quando você sabe o nome do arquivo. Com o kanata, `Tab+H/J/K/L` dá as setas sem tirar a mão do lugar. O `Ctrl+;` e o `` Ctrl+` `` não servem no ABNT2 (o primeiro vira zoom, o segundo usa tecla morta). Para abrir uma pasta (o antigo `Ctrl+o`), use a paleta: `Ctrl+Shift+p` → `open`.

--- | --- |
| `Ctrl+j` | Abre ou fecha o terminal. Funciona também de dentro dele, para voltar ao código |
| `espaço t` | O mesmo, no modo normal |
| `Ctrl+Tab` | Alterna entre os arquivos recentes: segure o Ctrl e aperte Tab para avançar, como o `Alt+Tab` |
| `Ctrl+o` / `Ctrl+i` | Volta / avança no histórico de saltos (substitui o `Ctrl+Alt+-` / `Ctrl+Alt+Shift+-`) |
| `espaço b` | Lista os arquivos abertos para escolher um |
| `espaço espaço` (ou `Ctrl+p`) | Abre qualquer arquivo do projeto; os recentes aparecem primeiro |
| `H` / `L` | Arquivo aberto anterior / seguinte (substitui o "topo/fim da tela" do vim) |
| `espaço q` | Fecha o arquivo atual |

No dia a dia: `Ctrl+o`/`Ctrl+i` e `Ctrl+Tab` resolvem quase tudo; `espaço espaço` quando você sabe o nome do arquivo. O `Ctrl+;` e o `` Ctrl+` `` não servem no ABNT2 (o primeiro vira zoom, o segundo usa tecla morta).

---

## Quando algo não responde

| Situação | Faça |
| --- | --- |
| Um atalho não funciona | `Super+R` (recarrega) e `cd ~/dotfiles && ./check.sh`; confira o atalho no `binds.conf` |
| A barra sumiu | `Super+Shift+W`; se não voltar, num terminal: `qs kill; setsid qs &` |
| Ficou preso no modo de redimensionar | `Esc` ou `Enter` |
| Tela bloqueada e o Quickshell travou | `Ctrl+Alt+F2`, faça login e rode `export WAYLAND_DISPLAY=wayland-0; qs -d; sleep 2; qs ipc call lock lock`; depois volte e desbloqueie |
| Mudou um atalho e quer garantir que está certo | `mango -c ~/.config/mango/config.conf -p` (sem saída = sem erros) |
| Teclado estranho (Caps/Tab/teclas presas) | Segure `Ctrl esquerdo + Espaço + Esc` (fecha o kanata); log em `~/.cache/kanata.log` |
| Atalho do tmux não funciona | `prefix r`; se o prefix não responder, `tmux source-file ~/.config/tmux/tmux.conf` |
| Cores ou itálico estranhos no Helix dentro do tmux | `tmux show -g default-terminal` deve dar `tmux-256color`; se der `screen-256color`, falta o `ncurses-term`. Instale e abra um servidor novo (`tmux kill-server`) |
