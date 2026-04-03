' PENDOLO-QB64-doppio.BAS
' Simulazione di due pendoli con oscillazioni grandi
' Marco da Venezia, 1988 rev. 2008-2025 QB64

DefDbl A-Z

Const PI = 3.141593
Const G = 9.81

Print "Simulazione pendolo con oscillazioni grandi e stacco"

' --- INPUT DATI ---
Input "Lunghezza della corda (m)"; lunghezza.corda
If lunghezza.corda < .1 Or lunghezza.corda > 100 Then lunghezza.corda = 1

Input "Angolo iniziale (gradi)"; angolo.gradi
If angolo.gradi < 0 Or angolo.gradi > 90 Then angolo.gradi = 45
angolo = angolo.gradi * PI / 180

Input "Altezza del gangio dal suolo"; altezza.gancio
If altezza.gancio < 1.1 * lunghezza.corda Or altezza.gancio > 3 * lunghezza.corda Then altezza.gancio = 2 * lunghezza.corda

Input "Gravità secondo pendolo (Luna = 1.62)"; G2
If G2 <= 0 Then G2 = 1.62


yDisplay = _DesktopHeight - 32
xDisplay = yDisplay * 16 / 9
Screen _NewImage(xDisplay, yDisplay, 256)
_ScreenMove 0, 0

col.testo = 0
col.sfondo = 7

Color col.testo, col.sfondo: Cls


' --- DEFINIZIONE QUOTE ---
quota.sfera.iniziale = altezza.gancio - lunghezza.corda * Cos(angolo)
quota.sfera.distacco = altezza.gancio - lunghezza.corda

' --- CALCOLO PERIODO ---
If angolo Then
    K = Sin(angolo / 2)
    k2 = K ^ 2
    sum = 1
    For n = 1 To 10
        num = 1: den = 1
        For j = 1 To n
            num = num * (2 * j - 1)
            den = den * (2 * j)
        Next j
        coeff = (num / den) ^ 2
        sum = sum + coeff * (k2 ^ n)
    Next n
    K = (PI / 2) * sum

    T = 4 * Sqr(lunghezza.corda / G) * K
    t0 = 2 * PI * Sqr(lunghezza.corda / G)
    errP = 100 * (T - t0) / t0

    T2 = 4 * Sqr(lunghezza.corda / G2) * K
    t02 = 2 * PI * Sqr(lunghezza.corda / G2)
    errP2 = 100 * (T2 - t02) / t02

End If

Cls

' --- DISEGNO E ANIMAZIONE ---
scala = yDisplay / 4 / lunghezza.corda
q.suolo = scala * altezza.gancio

rigaTesto = q.suolo \ 16 + 2
Locate rigaTesto, 2: Print "Lunghezza della corda: "; Using "##.### m"; lunghezza.corda
Locate , 2: Print "Angolo iniziale: "; Using "##.###ø"; angolo.gradi
Locate , 2: Print "Altezza del gangio dal suolo: "; Using "##.### m"; altezza.gancio
Print
Locate , 2: Print "Periodo realistico (T): "; Using "##.### s"; T
Locate , 2: Print "Periodo approssimato (T0): "; Using "##.### s"; t0
Locate , 2: Print "Errore rispetto al periodo approssimato: "; Using "##.##%"; errP
Print
Locate , 2: Print "Periodo realistico (T2): "; Using "##.### s"; T2
Locate , 2: Print "Periodo approssimato (T02): "; Using "##.### s"; t02
Locate , 2: Print "Errore rispetto al periodo approssimato: "; Using "##.##%"; errP2


Line (1, 1)-(xDisplay - 1, yDisplay - 1), 10, B
Line (0, q.suolo)-(xDisplay, q.suolo), 6 ' suolo

R = lunghezza.corda / 10 * scala ' raggio sfera

omega = 0
theta = angolo
caduta = 0

omega2 = 0
theta2 = angolo
caduta2 = 0

dt = .025

Do

    Ti = Timer

    'angoli pendoli
    alpha = -(G / lunghezza.corda) * Sin(theta)
    omega = omega + alpha * dt
    theta = theta + omega * dt

    alpha2 = -(G2 / lunghezza.corda) * Sin(theta2)
    omega2 = omega2 + alpha2 * dt
    theta2 = theta2 + omega2 * dt


    ' coordinate delle sfere
    x.pix = xDisplay / 3 + lunghezza.corda * Sin(theta) * scala
    y.pix = lunghezza.corda * Cos(theta) * scala

    x.pix2 = xDisplay * 2 / 3 + lunghezza.corda * Sin(theta2) * scala
    y.pix2 = lunghezza.corda * Cos(theta2) * scala


    ' disegno pendoli
    Circle (xDisplay / 3, 0), R / 2, 10 ' gancio
    Line (xDisplay / 3, 0)-(x.pix, y.pix), 11 ' corda
    Circle (x.pix, y.pix), R, 14 ' sfera

    Circle (xDisplay * 2 / 3, 0), R / 2, 10 ' gancio
    Line (xDisplay * 2 / 3, 0)-(x.pix2, y.pix2), 11 ' corda
    Circle (x.pix2, y.pix2), R, 14 ' sfera

    If angolo = 0 Then Exit Do

    If Timer - Ti < dt Then _Delay dt - Timer + Ti

    ' cancella corda
    Line (xDisplay / 3, 0)-(x.pix, y.pix), col.sfondo
    ' cancella sfera
    Circle (x.pix, y.pix), R, col.sfondo

    ' cancella corda 2
    Line (xDisplay * 2 / 3, 0)-(x.pix2, y.pix2), col.sfondo
    ' cancella sfera 2
    Circle (x.pix2, y.pix2), R, col.sfondo

    ' telemetria
    Locate 2, 2: Print "Pendolo 1"
    Locate , 2: Print Using "Angolo attuale: ##.### rad"; theta
    Locate , 2: Print Using "Quota relativa: ##.### m"; lunghezza.corda * Cos(theta)

    Locate 6, 2: Print "Pendolo 2"
    Locate , 2: Print Using "Angolo attuale: ##.### rad"; theta2
    Locate , 2: Print Using "Quota relativa: ##.### m"; lunghezza.corda * Cos(theta2)

Loop Until InKey$ = Chr$(27)

Locate 10, 2: Print "Premi un tasto per uscire ";
Sleep

