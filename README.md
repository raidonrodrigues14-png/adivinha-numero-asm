# Adivinhe o Número (Assembly x86 / DOS)

Jogo de adivinhação em Assembly x86 de 16 bits, num executável `.COM` de **198 bytes**.
O programa sorteia um número de 1 a 9 e diz "muito baixo" ou "muito alto" até você acertar.

## Como jogar

1. Instale o [DOSBox](https://www.dosbox.com/).
2. Baixe `adivinha.com` (ou compile, abaixo).
3. No DOSBox:

```
mount c C:\pasta\do\jogo
c:
adivinha
```

## Como compilar

Precisa do [NASM](https://www.nasm.us/):

```
nasm -f bin src/adivinha.asm -o adivinha.com
```

## Como funciona

| Trecho | O que faz |
|---|---|
| `int 21h` / `AH=2Ch` | lê o relógio do DOS; os centésimos de segundo viram a semente do sorteio |
| `div bl` | divide por 9; o resto (0 a 8) mais 1 vira o segredo (1 a 9) |
| `int 21h` / `AH=01h` | espera uma tecla |
| `cmp` + `jb` / `ja` | ignora o que não for dígito de 1 a 9 |
| `sub al,'0'` | converte o caractere da tecla no número |
| `cmp` + `je` / `ja` | compara o chute com o segredo e escolhe a mensagem |
| `jmp game_loop` | repete até acertar |
| `int 21h` / `AH=09h` | escreve texto terminado em `$` |
| `int 21h` / `AH=4Ch` | encerra o programa |

## Licença

MIT
