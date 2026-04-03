' PENDOLO2.BAS (QuickBASIC)
' Calcolo periodo di un pendolo reale (oscillazioni grandi)
' con simulazione stacco e traiettoria della sfera
' Marco da Venezia, 1988

DEFDBL A-Z

CLS
PRINT "Calcolo del periodo di un pendolo reale per oscillazioni grandi"
PRINT
PRINT "---------o--------"
PRINT "        / \       "
PRINT "       /   \      "
PRINT "      /     \     "
PRINT "     O       O    "
PRINT "                  "
PRINT "                  "
PRINT "__________________"
PRINT "       Suolo      "
PRINT

CONST PI = 3.141593
CONST G = 9.81

INPUT "Lunghezza della corda in metri"; lunghezza.corda
IF lunghezza.corda < .1 OR lunghezza.corda > 100 THEN lunghezza.corda = 1
INPUT "Angolo iniziale in gradi"; angolo.gradi
IF angolo.gradi < 0 OR angolo.gradi > 90 THEN angolo.gradi = 45
angolo.rad = angolo.gradi * PI / 180

' Approssimazione dell'integrale ellittico
K = SIN(angolo.rad / 2)
k2 = K * K
sum = 1
FOR n = 1 TO 10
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
PRINT "Periodo realistico (T): "; USING "##.### s"; t

' Calcolo periodo semplificato per confronto
t0 = 2 * PI * SQR(lunghezza.corda / G)
PRINT "Periodo approssimato (T0): "; USING "##.### s"; t0

errP = 100 * (t - t0) / t0
PRINT "Errore rispetto al periodo approssimato: "; USING "##.##%"; errP

altezza.gancio = 2 * lunghezza.corda
quota.sfera.iniziale = altezza.gancio - lunghezza.corda * COS(angolo.rad)
quota.sfera.distacco = altezza.gancio - lunghezza.corda
v.tangenziale = SQR(2 * G * (quota.sfera.iniziale - quota.sfera.distacco))
t.caduta = SQR(2 * quota.sfera.distacco / G)
x = v.tangenziale * t.caduta

PRINT USING "Quota relativa al punto di sospensione: ##.### m"; quota.sfera.iniziale
PRINT USING "Quota distacco: ##.### m"; quota.sfera.distacco
PRINT USING "Velocit… al distacco: ##.### m/s"; v.tangenziale
PRINT USING "Tempo di caduta (relativo): ##.### s"; t.caduta
PRINT USING "Distanza orizzontale percorsa: ##.### m"; x

