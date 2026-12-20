# csgo-cfg

Minha config de CS2 (o cfg se chama `oferecimentos`) no Linux (Omarchy/Hyprland), com 4:3 esticado via gamescope.

O CS2 e o Hyprland leem os arquivos direto deste repo por symlink, então qualquer mudança feita no jogo ou aqui já é a mesma coisa. É só commitar.

## instalar

```
git clone git@github.com:Eduardo-Barreto/csgo-cfg.git ~/csgo-cfg
~/csgo-cfg/install.sh
```

O `install.sh` linka o cfg na pasta do CS2, o `vibrance` em `~/.local/bin` e o ajuste do Caps Lock no `~/.config/hypr/local.lua`. Arquivo que já existia vira `.bak.<data>`. Se o CS2 estiver em outro lugar, passe `CS2_CFG=/caminho/para/csgo/cfg`.

Opções de inicialização do CS2 na Steam:

```
SDL_IM_MODULE=none XMODIFIERS=@im=none gamescope -W 2880 -H 1800 -r 120 -w 1280 -h 960 -S stretch -f --force-grab-cursor -- %command% +exec oferecimentos
```

`-W`/`-H` são a resolução da tela do notebook e `-w`/`-h` a resolução 4:3 do jogo. As duas variáveis do começo tiram o fcitx5 do jogo: dentro do gamescope ele prendia o teclado no chat e no console.

## comandos no console

- `ajuda`: lista tudo.
- `miras`: lista as miras. `mira_kscerato` é a padrão, e tem `mira_fnx`, `mira_simple`, `mira_ponto` e `mira_original`.
- `treino`: servidor local com bots, dinheiro e granada infinitos. `treino_ajuda` mostra os atalhos.
- `boltz`, `procon`, `aspx`: says.

## fora do jogo

- `vibrance on` / `vibrance off`: shader de vibrância na tela toda, no lugar do Digital Vibrance da NVIDIA, que não existe aqui. A força fica em `VIBRANCE` no `hypr/vibrance.glsl`.
- Caps Lock: no desktop ele é Compose. Com um jogo em foco vira tecla neutra, senão o Compose come a próxima tecla. O CS continua vendo o Caps pelo bind.

## o que é cada valor

- Mira: o update de 2026-09-22 trocou a mira pra pixels numa tela de `cl_crosshair_screen_height`. Código `CSGO-` antigo é ignorado sem aviso.
- Binds usam `scancodeN`, que é o formato do CS2 desde 2024. Bind por nome de tecla imprime "Interpreting bind command".
- `r_fullscreen_gamma`: número menor clareia, e o padrão é 2.2. Vale em tela cheia em janela.
- Viewmodel: 68 / 2.5 / 0 / -1.5, o mais usado pelos pros em 2026.
