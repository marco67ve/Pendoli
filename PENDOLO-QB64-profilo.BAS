' PENDOLO-QB64-profilo.BAS
' Simulazione pendolo con oscillazioni grandi e stacco e vista di profilo
' Marco da Venezia, 1988 rev. 2008 QB64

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
End If

v.tangenziale = Sqr(2 * G * (quota.sfera.iniziale - quota.sfera.distacco))
t.caduta = Sqr(2 * quota.sfera.distacco / G)
x = v.tangenziale * t.caduta

Cls

' --- DISEGNO E ANIMAZIONE ---
scala = yDisplay / 4 / lunghezza.corda
q.suolo = scala * altezza.gancio

rigaTesto = q.suolo \ 16 + 2
Locate rigaTesto, 2: Print "Lunghezza della corda: "; Using "##.### m"; lunghezza.corda
Locate , 2: Print "Angolo iniziale: "; Using "##.###ø"; angolo.gradi
Locate , 2: Print "Altezza del gangio dal suolo: "; Using "##.### m"; altezza.gancio

Locate , 2: Print "Periodo realistico (T): "; Using "##.### s"; T
Locate , 2: Print "Periodo approssimato (T0): "; Using "##.### s"; t0
Locate , 2: Print "Errore rispetto al periodo approssimato: "; Using "##.##%"; errP

Locate , 2: Print Using "Quota relativa al punto di sospensione: ##.### m"; quota.sfera.iniziale
Locate , 2: Print Using "Quota distacco: ##.### m"; quota.sfera.distacco
Locate , 2: Print Using "Velocit… orizzontale al distacco: ##.### m/s"; v.tangenziale
Locate , 2: Print Using "Tempo di caduta (relativo): ##.### s"; t.caduta
Locate , 2: Print Using "Distanza orizzontale percorsa con sgancio a 90°: ##.### m"; x

Line (1, 1)-(xDisplay - 1, yDisplay - 1), 10, B
Line (0, q.suolo)-(xDisplay, q.suolo), 6 ' suolo

R = lunghezza.corda / 10 * scala ' raggio sfera
omega = 0
theta = angolo
dt = .025
caduta = 0
' Tp = Timer ' per collaudo

Do
    ' ci = ci + 1 ' per collaudo
    Ti = Timer

    If caduta = 0 Then

        ' --- PENDOLO ---
        alpha = -(G / lunghezza.corda) * Sin(theta)
        omega = omega + alpha * dt
        theta = theta + omega * dt
        'If theta >= angolo Then ' per collaudo
        '    Locate , 2: Print Using "Oscillazione: ##.### s"; Timer - Tp: Tp = Ti
        '    LOCATE , 2: PRINT ci
        '    ci = 0
        'End If
        ' coordinate della sfera
        x.pix = xDisplay / 2 + lunghezza.corda * Sin(theta) * scala
        y.pix = 0 + lunghezza.corda * Cos(theta) * scala

        ' distacco naturale nel punto più basso (rarissimo)
        naturale = (Rnd > .9 And Abs(theta) < .1 * dt)

        ' distacco manuale
        manuale = (_KeyDown(32)) ' 32 = SPACE

        If naturale Or manuale Then
            v.tan = lunghezza.corda * omega
            v.tanpx = v.tan * scala
            ' componenti velocit… tangenziale
            vx = v.tanpx * Cos(theta)
            vy = -v.tanpx * Sin(theta)
            ' posizione iniziale della sfera
            x0 = x.pix
            y0 = y.pix
            T.volo = 0
            caduta = 1
        End If

        ' disegno pendolo
        Circle (xDisplay / 2, 0), R / 2, 10 ' gancio
        Line (xDisplay / 2, 0)-(x.pix, y.pix), 11 ' corda
        Circle (x.pix, y.pix), R, 14 ' sfera

        x.prof = lunghezza.corda * scala + xDisplay / 2 + 2 * R ' vista in profondità
        Circle (x.prof, 0), R / 2, 10 ' gancio
        Line (x.prof, 0)-(x.prof, y.pix), 11 ' corda
        ampiezzaX = lunghezza.corda * scala
        dist = (x.pix - xDisplay / 2) / ampiezzaX
        rProsp = R - dist * R / 2
        Circle (x.prof, y.pix), rProsp, 14

    Else

        ' --- CADUTA PARABOLICA ---
        T.volo = T.volo + dt
        x.pix = x0 + vx * T.volo
        y.pix = y0 + vy * T.volo + .5 * G * scala * T.volo ^ 2

        ' impatto col suolo
        If y.pix >= q.suolo - R Then
            y.pix = q.suolo - R
            Circle (x.pix, y.pix), R, 12
            Circle (x.prof, y.pix), R, 4
            Exit Do
        End If

        Circle (x.pix, y.pix), R, 14
        PSet (x.pix, y.pix)

    End If

    If Timer - Ti < dt Then _Delay dt - Timer + Ti

    ' cancella corda in fase pendolo
    If caduta = 0 Then
        Line (xDisplay / 2, 0)-(x.pix, y.pix), col.sfondo
        Line (x.prof, 0)-(x.prof, y.pix), col.sfondo
    End If
    ' cancella sfera
    Circle (x.pix, y.pix), R, col.sfondo
    Circle (x.prof, y.pix), rProsp, col.sfondo

    ' telemetria
    Locate 2, 2: Print Using "Angolo attuale: ##.### rad"; theta
    Locate , 2: Print Using "Quota relativa: ##.### m"; lunghezza.corda * Cos(theta)
    'Locate , 2: Print Int(x.pix) ' per collaudo

Loop Until InKey$ = Chr$(27)

Locate 5, 2: Print "Premi un tasto per uscire ";
Sleep


