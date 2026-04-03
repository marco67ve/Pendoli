' PENDOLO3.BAS (QuickBASIC, VGA, CPU 286+)
' Simulazione pendolo con oscillazioni grandi e stacco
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
angolo.rad = angolo.gradi * PI / 180

INPUT "Altezza del gangio dal suolo"; altezza.gancio
IF altezza.gancio < 1.1 * lunghezza.corda OR altezza.gancio > 2 * lunghezza.corda THEN altezza.gancio = 2 * lunghezza.corda

' --- DEFINIZIONE QUOTE ---
quota.sfera.iniziale = altezza.gancio - lunghezza.corda * COS(angolo.rad)
quota.sfera.distacco = altezza.gancio - lunghezza.corda

' --- CALCOLO PERIODO ---
IF angolo.rad THEN
    K = SIN(angolo.rad / 2)
    k2 = K ^ 2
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
    T = 4 * SQR(lunghezza.corda / G) * K
    t0 = 2 * PI * SQR(lunghezza.corda / G)
    errP = 100 * (T - t0) / t0
END IF

v.tangenziale = SQR(2 * G * (quota.sfera.iniziale - quota.sfera.distacco))
t.caduta = SQR(2 * quota.sfera.distacco / G)
x = v.tangenziale * t.caduta

SCREEN 12
VIEW SCREEN (1, 1)-(638, 478), 0, 10

LOCATE 17, 2: PRINT "Lunghezza della corda: "; USING "###.### m"; lunghezza.corda
LOCATE , 2: PRINT "Angolo iniziale: "; USING "##.###ø"; angolo.gradi
LOCATE , 2: PRINT "Altezza del gangio dal suolo: "; USING "###.### m"; altezza.gancio

LOCATE , 2: PRINT "Periodo realistico (T): "; USING "##.### s"; T
LOCATE , 2: PRINT "Periodo approssimato (T0): "; USING "##.### s"; t0
LOCATE , 2: PRINT "Errore rispetto al periodo approssimato: "; USING "##.##%"; errP

LOCATE , 2: PRINT USING "Quota relativa al punto di sospensione: ###.### m"; quota.sfera.iniziale
LOCATE , 2: PRINT USING "Quota distacco: ###.### m"; quota.sfera.distacco
LOCATE , 2: PRINT USING "Velocit… orizzontale al distacco: ##.### m/s"; v.tangenziale
LOCATE , 2: PRINT USING "Tempo di caduta (relativo): ##.### s"; t.caduta
LOCATE , 2: PRINT USING "Distanza orizzontale percorsa: ###.### m"; x

' --- DISEGNO E ANIMAZIONE ---
scala = 120 / lunghezza.corda
q.suolo = scala * altezza.gancio
LINE (0, q.suolo)-(640, q.suolo), 6 ' suolo
R = lunghezza.corda / 10 * scala ' raggio sfera
omega = 0
theta = angolo.rad
dt = .055 ' coerente per cicli pendolo e CPU 286+
caduta = 0

DO
    ' ci = ci + 1 ' per collaudo
    Ti = TIMER

    IF caduta = 0 THEN
       
        ' --- PENDOLO ---
        alpha = -(G / lunghezza.corda) * SIN(theta)
        omega = omega + alpha * dt
        theta = theta + omega * dt

        'IF theta >= angolo.rad THEN ' per collaudo
        '    LOCATE , 2: PRINT USING "Oscillazione: ##.### s"; TIMER - Tp: Tp = Ti
        '    LOCATE , 2: PRINT ci
        '    ci = 0
        'END IF

        ' coordinate della sfera
        x.pix = 320 + lunghezza.corda * SIN(theta) * scala
        y.pix = 0 + lunghezza.corda * COS(theta) * scala

        ' se pallina nel punto basso
        IF RND > .1 AND ABS(theta) < .1 * dt THEN
            v.tan = lunghezza.corda * omega
            v.tanpx = v.tan * scala
            ' componenti velocit… tangenziale
            vx = v.tanpx * COS(theta)
            vy = -v.tanpx * SIN(theta)
            ' posizione iniziale della sfera
            x0 = x.pix
            y0 = y.pix
            T.volo = 0
            caduta = 1
        END IF

        ' disegno pendolo
        CIRCLE (320, 0), R / 2, 10 ' gancio
        LINE (320, 0)-(x.pix, y.pix), 11 ' corda
        CIRCLE (x.pix, y.pix), R, 14 ' sfera

    ELSE
       
        ' --- CADUTA PARABOLICA ---
        T.volo = T.volo + dt
        x.pix = x0 + vx * T.volo
        y.pix = y0 + vy * T.volo + .5 * G * scala * T.volo ^ 2
        ' impatto col suolo
        IF y.pix >= q.suolo - R THEN
            y.pix = q.suolo - R
            CIRCLE (x.pix, y.pix), R, 12
            EXIT DO
        END IF
        CIRCLE (x.pix, y.pix), R, 14
        PSET (x.pix, y.pix)

    END IF

    WHILE TIMER - Ti < .01: WEND ' pausa forzata
    
    ' cancella corda in fase pendolo
    IF caduta = 0 THEN LINE (320, 0)-(x.pix, y.pix), 0
    ' cancella sfera
    CIRCLE (x.pix, y.pix), R, 0

    ' telemetria
    LOCATE 2, 2: PRINT USING "Angolo attuale: ##.### rad"; theta
    LOCATE , 2: PRINT USING "Quota relativa: ###.### m"; lunghezza.corda * COS(theta)
    'LOCATE , 2: PRINT INT(x.pix) ' per collaudo

LOOP UNTIL INKEY$ = CHR$(27)

LOCATE 29, 2: PRINT "Premi un tasto per uscire ";
SLEEP
SCREEN 0

