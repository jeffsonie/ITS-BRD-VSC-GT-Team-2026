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



;Reg. | Bedeutung
;-----|-----------
;R0 | i (aktuelle Zahl)
;R1 | Obergrenze 1000
;R2 | j in Schritt 2
;R3 | Basisadresse Sieb
;R4 | Hilfsregister in Schritt 2
;R5 | Wert aus Sieb in Schritt 3
;R6 | Speicheradresse Ergebnis in Schritt 3


; 0 und 1 aud 0 setzen 

    mov R0, #0 ; 0 auf 0 setzen
    ldr R3, =Sieb ; Sieb-Liste laden
    strh R0, [R3]  ; Sieb[0] und Sieb[1] auf 0 setzen
  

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


        mov R0, #2 ; i = 2
        ldr R1, =1000 ; Obergrenze laden

until_2

        mul R2, R0, R0 ; i*i berechnen
        cmp R2, R1 ; Prüfen, ob i*i > 1000
        bhi enddo_2 ; wenn ja, zu enddo_2 springen

do_2

        ldrb R4, [R3, R0] ; sieb[i] laden
if_1
        cmp R4, #1 ;vergleichen, ob sieb[i] == 1
        bne step_2 ; wenn nein, zu step_2 springen

while_1

        cmp R2, R1 ; Prüfen, ob j <= 1000 
        bhi endwhile_1 ; wenn j > 1000, zu endwhile_1 springen

        mov R4, #0 ; sieb[j] = 0 die Zahl als Nicht-Primzahl markieren
        strb R4, [R3, R2] ; Vielfaches als Nicht-Primzahl markieren

        add R2, R2, R0 ; j = j + i, Zum nächsten Vielfachen gehen
        B while_1 ; zurück zu while_1 springen

endwhile_1

        ; Ende der while Schleife

step_2
        add R0, R0, #1 ; i = i + 1
        B until_2 ; zurück zu until_2
 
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

    ldr R3, =Sieb ; Sieb-Liste laden
    ldr R6, =Ergebnis ; Ergebnis-Liste laden
for_3
       mov R0, #2 ; i = 2
       ldr R1, =1000 ; Obergrenze laden
until_3

      cmp R0, R1 ; Prüfen, ob i <= 1000
      mov R4, #1 ; 1 in R4 laden
      bhi enddo_3 ; wenn i > 1000, zu enddo_3 springen
do_3
        ldrb R5, [R3, R0] ; sieb[i] laden
if_3
        cmp R5, #1 ; Prüfen, ob sieb[i] == 1
        bne step_3 ; wenn nein, zu step_3 springen
then_3
        strh R0, [R6],#2 ; Primzahl in der Ergebnis-Liste speichern und R6 um 2 erhöhen

step_3
        add R0, R0, #1 ; i = i + 1
        B until_3 ; zurück zu until_3 springen

enddo_3

        ; Ende der for-Schleife

    b .

    ALIGN
    END

