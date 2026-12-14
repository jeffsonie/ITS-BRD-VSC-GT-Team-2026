Stoppuhr



1. Eingaben (Inputs)

- Taster über GPIO_F_PIN einlesen
- Tasterzustände erkennen (0 = gedrückt)

2. Verarbeitung (Logik)

- Tasterzustände mithilfe von Bitoperationen auswerten
- Entsprechende LED-Bits bestimmen

3. Ausgaben (Outputs)

- LEDs über GPIO_D_SET und GPIO_D_CLR steuern
- Text und Zeichen auf dem TFT-Display ausgeben

4. Geplante Unterprogramme

- readButtons – Tasterzustände einlesen
- Tasterzustände einlesen und asugeben

- updateLEDs – LEDs entsprechend den Tasterzuständen ansteuern
LED Zustände ansteuern und ausgeben 

- displayText – Text auf dem TFT ausgeben

5. Umsetzung und Tests

- Rahmenprogramm untersuchen
- Tasterabfrage testen
- LED-Ansteuerung testen
- TFT-Ausgabe testen
- Unterprogramme implementieren und dokumentieren