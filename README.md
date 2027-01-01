![Capa do jogo](capa-space-invaders.jpeg)

# Space Invaders: Lucky Block Update

Projeto desenvolvido em **Godot 4.7.1** como uma versão modificada de **Space Invaders**.

## Sobre o jogo

O jogador controla uma nave na parte inferior da tela e precisa eliminar todos os alienígenas antes que sejam atingidos por seus disparos ou alcancem a área do jogador.

A principal novidade é o **Lucky Block**: uma caixa surpresa que aparece durante a partida. Ao acertar a caixa com um tiro, ela ativa aleatoriamente um dos quatro efeitos abaixo. Todos os efeitos duram **6 segundos**.

### Efeitos positivos

- **Tiro rápido:** reduz o intervalo entre disparos de `0,4` para `0,12` segundos.
- **Invencibilidade:** impede que disparos inimigos eliminem a nave.

### Efeitos negativos

- **Lentidão:** reduz a velocidade de movimento da nave.
- **Controles invertidos:** troca os controles esquerda e direita.

O efeito ativo é exibido no HUD por um ícone específico.

## Inspiração no original

Space Invaders Lucky Block Update mantém os principais elementos de um jogo de tiro fixo clássico:

- invasores organizados em uma formação em grade;
- movimento lateral da formação;
- descida gradual dos alienígenas;
- disparos aleatórios dos inimigos;
- barreiras de proteção entre o jogador e os invasores;
- nave controlada na parte inferior da tela;
- pontuação por eliminações;
- telas de vitória e fim de jogo.

A modificação adiciona caixas surpresa com efeitos temporários, somando elementos de risco e recompensa à jogabilidade tradicional.

## Objetivo

- eliminar todos os alienígenas;
- acumular pontos;
- usar os efeitos dos Lucky Blocks a seu favor;
- evitar que os disparos inimigos atinjam a nave;
- impedir que os alienígenas cheguem à área do jogador.

## Pontuação

- **Alienígena eliminado:** 100 pontos.
- **Nave bônus:** 500 pontos.

## Controles

| Ação | Teclado | Controle |
|---|---|---|
| Mover para a esquerda | `A` ou seta para a esquerda | Analógico esquerdo ou D-pad para a esquerda |
| Mover para a direita | `D` ou seta para a direita | Analógico esquerdo ou D-pad para a direita |
| Disparar | `Espaço` | Não configurado |

Os controles do teclado possuem prioridade normal pelas ações `ui_left`, `ui_right` e `shoot`. O teclado pode ser substituído por um controle compatível com a entrada de joystick configurada no projeto.

> Quando o efeito **Controles invertidos** está ativo, as direções esquerda e direita são invertidas por 6 segundos.

## Requisitos

- **Godot Engine 4.7** ou uma versão compatível do Godot 4.
- Sistema operacional compatível com Godot, como Windows, Linux ou macOS.

## Instalação do Godot

1. Acesse a página oficial de downloads do Godot:
   <https://godotengine.org/download/>
2. Baixe o **Godot Engine** para o seu sistema operacional.
3. Extraia o arquivo baixado em uma pasta de sua preferência.
4. Execute o arquivo do Godot:
   - no Windows, normalmente `Godot_v4*.exe`;
   - no Linux, o executável extraído;
   - no macOS, mova o aplicativo para a pasta Aplicativos e execute-o.
5. Abra o Godot Project Manager.

Não é necessário usar o .NET SDK deste projeto. Ele foi configurado como Godot 4 GDScript, com o recurso gráfico **Forward Plus**.

## Executando o projeto

### Pelo Godot Project Manager

1. Abra o Godot.
2. Clique em **Importar**.
3. Selecione o arquivo `project.godot` desta pasta.
4. Clique em **Importar e editar** ou **Executar**.
5. Pressione `F5` ou clique no botão **Executar projeto** no canto superior direito.

### Pela linha de comando

Estando na pasta do projeto, execute:

```powershell
godot --path .
```

Em sistemas onde o executável possui outro nome, substitua `godot` pelo nome ou caminho do binário:

```powershell
& "C:\CAMINHO\Godot.exe" --path .
```

A cena inicial configurada no projeto é o menu principal em `cenas/menu_game.tscn`.

## Estrutura principal

- `cenas/main.tscn`: partida principal, pontuação e HUD.
- `cenas/jogador.gd`: movimento, disparo e efeitos temporários.
- `cenas/alien.gd`: comportamento e disparo dos alienígenas.
- `cenas/group_aliens.gd`: formação, descida, bônus e controle da vitória.
- `cenas/lucky_block.gd`: seleção aleatória do efeito da caixa surpresa.
- `cenas/bloco.gd`: barreiras destrutíveis.
- `cenas/menu_game.tscn`: menu inicial.
- `cenas/gamer_over.tscn`: tela de fim de jogo.
- `cenas/menu_vitoria.tscn`: tela de vitória.
- `Sprites/`: sprites e imagens do jogo.
- `sfx/`: efeitos sonoros e áudio.
- `fonts/`: fontes utilizadas na interface.
