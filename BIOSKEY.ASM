; ============================================================
; BIOSKEY.ASM
; BIOS keyboard input (INT 16H) and video output (INT 10H)
; MASM 5.0, 16-bit DOS EXE
;
; Input/output:
;   - Keyboard status and key reading use BIOS INT 16H.
;   - Character display uses BIOS INT 10H.
;   - The only DOS interrupt is INT 21H/AH=4CH to terminate
;     the EXE program normally.
; ============================================================

.MODEL SMALL
.STACK 100H

.DATA
; No application data is required.

.CODE

START:
    ; Initialize DS for the SMALL memory model.
    MOV AX, @DATA
    MOV DS, AX

    ; Set 80-column, 25-row color text mode.
    MOV AX, 0003H
    INT 10H

MAIN_LOOP:

    ; INT 16H, AH=02H:
    ; AL bit 0 = right Shift pressed
    ; AL bit 1 = left Shift pressed
    MOV AH, 02H
    INT 16H

    ; Exit if either Shift key is currently down.
    TEST AL, 03H
    JNZ EXIT_PROGRAM

    ; INT 16H, AH=01H:
    ; Check whether a key is waiting.
    ; ZF=1 means no key is available.
    MOV AH, 01H
    INT 16H
    JZ MAIN_LOOP

    ; INT 16H, AH=00H:
    ; Read key. AL=ASCII code, AH=scan code.
    MOV AH, 00H
    INT 16H

    ; Ignore keys that do not have an ASCII character.
    CMP AL, 00H
    JE MAIN_LOOP

    ; INT 10H, AH=0EH:
    ; Display character in AL using BIOS teletype output.
    MOV AH, 0EH
    MOV BH, 00H
    MOV BL, 07H
    INT 10H

    JMP MAIN_LOOP

EXIT_PROGRAM:
    ; Normal DOS EXE termination.
    ; Keyboard input and screen output above use BIOS only.
    MOV AX, 4C00H
    INT 21H

END START
