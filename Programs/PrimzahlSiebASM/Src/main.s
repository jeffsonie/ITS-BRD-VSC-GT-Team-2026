;******************** (C) COPYRIGHT HAW-Hamburg ********************************
;* File Name          : main.s
;* Author             : Arash & Dennis
;* Version            : V1.0
;* Date               : 28.11.2026
;* Description        : Sieb des Eratosthenes
;*******************************************************************************


; 1. VORBEREITUNG
; Eine Siebliste mit 1001 Elementen zu je 1 Byte vorsehen
; Eine zweite Liste für die gefundenen Primzahlen vorsehen (2 Byte pro Element)
; Die Zahlen 0 und 1 bleiben auf 0


;
; for (int i = 2; i <= 1000; i++) {       // Zahlen von 2 bis 1000 durchgehen
;     sieb_liste[i] = 1;                 // Alle Zahlen zunächst als mögliche Primzahlen markieren
; }

for_1

        ; i = 2 setzen
        ; Obergrenze 1000 laden
        ; Startadresse der Siebliste laden
        ; Wert 1 zum Markieren vorbereiten

        mov R0, #2
        ldr R1, =1000
        ldr R3, =sieb_liste
        mov R2, #1

until_1

        ; Prüfen, ob i <= 1000
        ; Wenn i > 1000, zu enddo_1 springen

        cmp R0, R1
        bhi enddo_1

do_1

        ; sieb_liste[i] = 1
        ; Aktuelle Zahl als mögliche Primzahl markieren

        strb R2, [R3, R0]

step_1

        ; i = i + 1
        ; Zurück zu until_1 springen

        add R0, R0, #1
        B until_1

enddo_1

        ; Ende der Vorbereitung


; 2. SIEBEN
; for (int i = 2; i <= 1000; i++) {   // Zahlen ab 2 durchgehen
;
;     if (i*i > 1000) break;           // Abbrechen, wenn das Quadrat größer als 1000 ist
;
;     if (sieb_liste[i] == 0) continue; // Bereits gestrichene Zahlen überspringen
;
;     int j = i*i;                     // Beim Quadrat von i anfangen
;
;     while (j <= 1000) {             // Solange j nicht größer als 1000 ist
;         sieb_liste[j] = 0;           // Vielfaches als Nicht-Primzahl markieren
;         j = j + i;                   // Zum nächsten Vielfachen gehen
;     }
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

        ; Prüfen, ob sieb_liste[i] == 0
        ; Wenn ja, zu step_2 springen

        ldrb R4, [R3, R0]
        cmp R4, #0
        beq step_2

while_1

        ; Prüfen, ob j <= 1000
        ; Wenn j > 1000, zu endwhile_1 springen

        cmp R2, R1
        bhi endwhile_1

        ; sieb_liste[j] = 0
        ; Vielfaches als Nicht-Primzahl markieren

        mov R4, #0
        strb R4, [R3, R2]

        ; j = j + i
        ; Zum nächsten Vielfachen gehen
        ; Zurück zu while_1 springen

        add R2, R2, R0
        B while_1

endwhile_1

        ; Ende der while-Schleife

step_2

        ; i = i + 1
        ; Zurück zu until_2 springen

        add R0, R0, #1
        B until_2

enddo_2

        






; 3. ABSPEICHERN
; int anzahl = 0;                      // Position in der Ergebnisliste
;
; for (int i = 2; i <= 1000; i++) {   // Siebliste durchgehen
;
;     if (sieb_liste[i] == 1) {       // Prüfen, ob die Zahl eine Primzahl ist
;         primzahlen[anzahl] = i;      // Primzahl in der zweiten Liste speichern
;         anzahl++;                   // Zur nächsten freien Stelle gehen
;     }
; }