;******************** (C) COPYRIGHT HAW-Hamburg ********************************
;* File Name          : main.s
;* Author             : Arash & Dennis
;* Version            : V1.0
;* Date               : 28.11.2026
;* Description        : Sieb des Eratosthenes
;*******************************************************************************
    EXTERN initITSboard ; Helper to organize the setup of the board

    EXPORT main         ; we need this for the linker - In this context it set the entry point,too


;* We need some data to work on
    AREA DATA, DATA, align=2    
Sieb    FILL 1001,1,1
Ergebnis   FILL 1000,0,1

    ALIGN 2
Primzahlen SPACE 336

;* We need minimal memory setup of InRootSection placed in Code Section 
    AREA  |.text|, CODE, READONLY, ALIGN = 3    
    ALIGN   

main
    BL initITSboard


; 1. VORBEREITUNG
; Eine Siebliste mit 1001 Elementen zu je 1 Byte 
; Eine zweite Liste für die gefundenen Primzahlen (2 Byte pro Element)
; Die Zahlen 0 und 1 bleiben auf 0 da sie keine Primzahlen sind


;
; for (int i = 2; i <= 1000; i++) {       // Zahlen von 2 bis 1000 durchgehen
;     sieb_liste[i] = 1;                 // Alle Zahlen zunächst als mögliche Primzahlen markieren
; }

; 0 und 1 aud 0 setzen 
    mov R0, #0
    ldr R3, =Sieb
    strh R0, [R3]  
  

; 2. SIEBEN
; for (int i = 2; i*i <= 1000; i++) {   // Zahlen ab 2 durchgehen
;
;
;     if (sieb_liste[i] == 1){         // Wenn Primzahl ist weiter machen 
;
;     int j = i*i;                     // Beim Quadrat von i anfangen
;
;     while (j <= 1000) {              // Solange j nicht größer als 1000 ist
;         sieb_liste[j] = 0;           // Vielfaches als Nicht-Primzahl markieren
;         j = j + i;                   // Zum nächsten Vielfachen gehen
;     }
;   }
; }

for_2

        ; i = 2 setzen
        ; Obergrenze 1000 laden

        mov R0, #2
        ldr R1, =1000

until_2

        ; i * i berechnen (j = i*i)
        ; Prüfen, ob i*i > 1000
        ; Wenn ja, zu enddo_2 springen

        mul R2, R0, R0
        cmp R2, R1
        bhi enddo_2

do_2

        ; Prüfen, ob sieb[i] == 1
        ; Wenn nein, zu step_2 springen

        ldrb R4, [R3, R0]
if_1
        cmp R4, #1
        bne step_2

while_1

        ; Prüfen, ob j <= 1000
        ; Wenn j > 1000, zu endwhile_1 springen

        cmp R2, R1
        bhi endwhile_1

        ; sieb[j] = 0
        ; Vielfaches als Nicht-Primzahl markieren

        mov R4, #0
        strb R4, [R3, R2]

        ; j = j + i
        ; Zum nächsten Vielfachen gehen
        ; Zurück zu while_1 springen

        add R2, R2, R0
        B while_1

endwhile_1

        ; Ende der while Schleife

step_2

        ; i = i + 1
        ; Zurück zu until_2 springen

        add R0, R0, #1
        B until_2

enddo_2

        ; Ende der for-Schleife






; 3. ABSPEICHERN
;                 
;
; for (int i = 2; i <= 1000;) {   // Siebliste durchgehen
;
;     if (sieb[i] == 1) {       // Prüfen, ob die Zahl eine Primzahl ist
;         primzahlen[anzahl] = i;     // Primzahl in der zweiten Liste speichern
;                         
;     }
; }

    ldr R3, =Sieb
    ldr R6, =Ergebnis
for_3
       mov R0, #2
       ldr R1, =1000
until_3

      cmp R0, R1
      mov R4, #1
      bhi enddo_3
do_3
        ldrb R5, [R3, R0]
if_3
        cmp R5, #1
        bne step_3
then_3
        strh R0, [R6],#2

step_3
        add R0, R0, #1
        B until_3

enddo_3

        ; Ende der for-Schleife

    b .

    ALIGN
    END