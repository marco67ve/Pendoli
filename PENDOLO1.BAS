' PENDOLO1.BAS (BASIC)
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

CONST Pi = 3.141593
CONST G = 9.81

INPUT "Lunghezza della corda in metri"; L
IF L < .1 OR L > 100 THEN L = 1
INPUT "Angolo iniziale in gradi (0ö90)"; Deg
IF Deg < 0 OR Deg > 90 THEN Deg = 45

theta = Deg * Pi / 180

' Approssimazione dell'integrale ellittico completo K(k) con serie fino a k^6
k = SIN(theta / 2)
k2 = k * k
k4 = k2 * k2
k6 = k4 * k2
k = (Pi / 2) * (1 + (1 / 4) * k2 + (9 / 64) * k4 + (25 / 256) * k6)

T = 4 * SQR(L / G) * k
PRINT "Periodo realistico (T):"; T

T0 = 2 * Pi * SQR(L / G)
PRINT "Periodo approssimato (s):"; T0

errP = 100 * (T - T0) / T0
PRINT "Errore percentuale rispetto al periodo semplificato:"; errP

H.gancio = 2 * L ' gancio a 2*L dal suolo

H.sfera.ini = H.gancio - L * COS(theta)
PRINT "Quota relativa al punto di sospensione:"; H.sfera.ini

H.sfera.dis = H.gancio - L
PRINT "Quota distacco:"; H.sfera.dis

v = SQR(2 * G * (H.sfera.ini - H.sfera.dis))
PRINT "Velocit… al distacco:"; v

PRINT "Tempo di caduta:"; T
T = SQR(2 * H.sfera.dis / G)

x = v * T
PRINT "Distanza orizzontale percorsa:"; x

