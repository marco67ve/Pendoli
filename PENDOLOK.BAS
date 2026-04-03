' PENDOLOK.BAS (QuickBASIC)
' Confronto grado di sviluppo in serie di Tayolor dell'integrale ellittico
' per la simulazione del pendolo con oscillazioni grandi e stacco
' Marco da Venezia, 1988

DEFDBL A-Z

CONST PI = 3.141593
CONST G = 9.81

PRINT "Simulazione pendolo con oscillazioni grandi e stacco"

' --- INPUT DATI ---
INPUT "Lunghezza della corda (m)"; lunghezza.corda
IF lunghezza.corda < .1 OR lunghezza.corda > 100 THEN lunghezza.corda = 1

INPUT "Angolo iniziale (gradi)"; angolo.gradi
IF angolo.gradi < 0 OR angolo.gradi > 90 THEN angolo.gradi = 45
angolo = angolo.gradi * PI / 180

INPUT "Altezza del gangio dal suolo"; altezza.gancio
IF altezza.gancio < 1.1 * lunghezza.corda OR altezza.gancio > 2 * lunghezza.corda THEN altezza.gancio = 2 * lunghezza.corda

quota.sfera.iniziale = altezza.gancio - lunghezza.corda * COS(angolo)
quota.sfera.distacco = altezza.gancio - lunghezza.corda
OPEN "pendolok.dat" FOR OUTPUT AS #1

' --- CALCOLO PERIODO ---
DO
grado = grado + 1
IF angolo THEN
    K = SIN(angolo / 2)
    k2 = K ^ 2
    sum = 1
    FOR n = 1 TO grado
        num = 1: den = 1
        FOR j = 1 TO n
            num = num * (2 * j - 1)
            den = den * (2 * j)
        NEXT j
        coeff = (num / den) ^ 2
        sum = sum + coeff * (k2 ^ n)
    NEXT n
    K = (PI / 2) * sum
    t = 4 * SQR(lunghezza.corda / G) * K
    t0 = 2 * PI * SQR(lunghezza.corda / G)
    errP = 100 * (t - t0) / t0
END IF

v.tangenziale = SQR(2 * G * (quota.sfera.iniziale - quota.sfera.distacco))
t.caduta = SQR(2 * quota.sfera.distacco / G)
x = v.tangenziale * t.caduta

PRINT #1, USING "Lunghezza della corda: ###.### m"; lunghezza.corda
PRINT #1, USING "Angolo iniziale: ##.###ø"; angolo.gradi
PRINT #1, USING "Altezza del gangio dal suolo: ###.### m"; altezza.gancio
PRINT #1, USING "Periodo realistico (T) ##.### s con Grado ##: "; t; grado
PRINT #1, USING "Periodo approssimato (T0): ##.### s"; t0
PRINT #1, USING "Errore rispetto al periodo approssimato: ##.##%"; errP

PRINT #1, USING "Quota relativa al punto di sospensione: ###.### m"; quota.sfera.iniziale
PRINT #1, USING "Quota distacco: ###.### m"; quota.sfera.distacco
PRINT #1, USING "Velocit… orizzontale al distacco: ##.### m/s"; v.tangenziale
PRINT #1, USING "Tempo di caduta (relativo): ##.### s"; t.caduta
PRINT #1, USING "Distanza orizzontale percorsa: ###.### m"; x
PRINT #1,

LOOP UNTIL grado <= 10

CLOSE
