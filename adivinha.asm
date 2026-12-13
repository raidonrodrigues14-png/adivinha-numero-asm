; ============================================================
;  ADIVINHE O NUMERO  -  jogo para DOS em Assembly x86 (16 bits)
;
;  O computador sorteia um numero de 1 a 9 e voce tenta
;  adivinhar. A cada chute ele diz "muito baixo" ou "muito alto"
;  ate voce acertar.
;
;  Montar:  nasm -f bin adivinha.asm -o adivinha.com
;  Rodar :  no DOSBox, digite  adivinha
; ============================================================

        org 100h                ; programas .COM comecam no endereco 100h

; ------------------------------------------------------------
;  1) SORTEAR O NUMERO SECRETO (1 a 9)
;     Usamos os centesimos de segundo do relogio do DOS.
; ------------------------------------------------------------
start:
        mov ah, 2Ch             ; funcao 2Ch: ler a hora do sistema
        int 21h                 ; retorna DL = centesimos de segundo (0-99)

        mov al, dl              ; AL = centesimos
        xor ah, ah              ; AX = AL (zera a parte alta)
        mov bl, 9
        div bl                  ; AX / 9  ->  AH = resto (0 a 8)
        inc ah                  ; resto + 1  ->  numero de 1 a 9
        mov [secret], ah        ; guarda o segredo na memoria

; ------------------------------------------------------------
;  2) MENSAGEM DE BOAS-VINDAS
; ------------------------------------------------------------
        mov dx, msg_intro
        mov ah, 09h             ; funcao 09h: escrever texto terminado em '$'
        int 21h

; ------------------------------------------------------------
;  3) LACO PRINCIPAL: pedir um chute e comparar
; ------------------------------------------------------------
game_loop:
        mov dx, msg_prompt
        mov ah, 09h
        int 21h

        mov ah, 01h             ; funcao 01h: esperar uma tecla (AL = tecla)
        int 21h

        ; ignora tudo que nao for um digito de '1' a '9'
        cmp al, '1'
        jb  game_loop           ; menor que '1'  -> pergunta de novo
        cmp al, '9'
        ja  game_loop           ; maior que '9'  -> pergunta de novo

        sub al, '0'             ; converte o caractere ('5' = 35h) em numero (5)
        cmp al, [secret]        ; compara o chute com o segredo
        je  win                 ; igual   -> acertou
        ja  too_high            ; maior   -> chute alto demais

        mov dx, msg_low         ; senao, o chute foi baixo demais
        jmp show

too_high:
        mov dx, msg_high

show:
        mov ah, 09h
        int 21h
        jmp game_loop           ; volta e pede outro chute

; ------------------------------------------------------------
;  4) ACERTOU: mostra a mensagem e encerra o programa
; ------------------------------------------------------------
win:
        mov dx, msg_win
        mov ah, 09h
        int 21h

        mov ax, 4C00h           ; funcao 4Ch: encerrar (codigo de saida 0)
        int 21h

; ------------------------------------------------------------
;  DADOS
;  13,10 = pular linha (CR+LF)   '$' = fim do texto para o DOS
; ------------------------------------------------------------
secret    db 0

msg_intro db 'ADIVINHE O NUMERO', 13, 10
          db 'Pensei em um numero de 1 a 9.', 13, 10, '$'
msg_prompt db 13, 10, 'Seu chute: $'
msg_low   db 13, 10, 'Muito baixo!$'
msg_high  db 13, 10, 'Muito alto!$'
msg_win   db 13, 10, 'Acertou! Parabens!', 13, 10, '$'
