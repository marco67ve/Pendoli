' PENDOLO-QB64-profilo-bis.BAS (vers. strutturata)
' Simulazione pendolo con oscillazioni grandi e stacco e vista di profilo
' Marco da Venezia, 1988 rev. 2008-2025 QB64

DefDbl A-Z

DECLARE SUB InputDati (lunghezza.corda, angolo.gradi, altezza.gancio)
DECLARE SUB CalcolaFisica (lunghezza.corda, angolo.gradi, altezza.gancio, quota.sfera.iniziale, quota.sfera.distacco, T, t0, errP, v.tangenziale, t.caduta, x)
DECLARE SUB StampaCalcoli (lunghezza.corda, angolo.gradi, altezza.gancio, quota.sfera.iniziale, quota.sfera.distacco, T, t0, errP, v.tangenziale, t.caduta, x, q.suolo)
DECLARE SUB LoopAnimazione (lunghezza.corda, angolo.gradi, altezza.gancio, quota.sfera.distacco, v.tangenziale, T, t0, q.suolo)

Const PI = 3.141593
Const G = 9.81

Const col.sfondo = 7 ' Colore sfondo (es. Bianco)
Const col.testo = 0 ' Colore testo (es. Nero)

' --- INIZIALIZZAZIONE GLOBALE ---
Dim Shared lunghezza.corda, angolo.gradi, altezza.gancio, angolo
Dim Shared quota.sfera.iniziale, quota.sfera.distacco
Dim Shared T, t0, errP, v.tangenziale, t.caduta, x
Dim Shared xDisplay, yDisplay, scala, q.suolo, rigaTesto ' Variabili per la grafica

Call InputDati(lunghezza.corda, angolo.gradi, altezza.gancio)

yDisplay = _DesktopHeight - 32
xDisplay = yDisplay * 16 / 9
Screen _NewImage(xDisplay, yDisplay, 256)
_ScreenMove 0, 0
Color col.testo, col.sfondo: Cls

scala = yDisplay / 4 / lunghezza.corda
q.suolo = scala * altezza.gancio

Call CalcolaFisica(lunghezza.corda, angolo.gradi, altezza.gancio, quota.sfera.iniziale, quota.sfera.distacco, T, t0, errP, v.tangenziale, t.caduta, x)

Call StampaCalcoli(lunghezza.corda, angolo.gradi, altezza.gancio, quota.sfera.iniziale, quota.sfera.distacco, T, t0, errP, v.tangenziale, t.caduta, x, q.suolo)

Call LoopAnimazione(lunghezza.corda, angolo.gradi, altezza.gancio, quota.sfera.distacco, v.tangenziale, T, t0, q.suolo)

Locate 5, 2: Print "Premi un tasto per uscire ";
Sleep
End


Sub InputDati (lunghezza.corda, angolo.gradi, altezza.gancio)

    Print "Simulazione pendolo con oscillazioni grandi e stacco"

    ' --- INPUT DATI ---
    Input "Lunghezza della corda (m)"; lunghezza.corda
    If lunghezza.corda < .1 Or lunghezza.corda > 100 Then lunghezza.corda = 1

    Input "Angolo iniziale (gradi)"; angolo.gradi
    If angolo.gradi < 0 Or angolo.gradi > 90 Then angolo.gradi = 45
    angolo = angolo.gradi * PI / 180 ' Da gradi a radianti

    Input "Altezza del gangio dal suolo"; altezza.gancio
    If altezza.gancio < 1.1 * lunghezza.corda Or altezza.gancio > 3 * lunghezza.corda Then altezza.gancio = 2 * lunghezza.corda
End Sub

Sub CalcolaFisica (lunghezza.corda, angolo.gradi, altezza.gancio, quota.sfera.iniziale, quota.sfera.distacco, T, t0, errP, v.tangenziale, t.caduta, x)

    ' --- DEFINIZIONE QUOTE ---
    quota.sfera.iniziale = altezza.gancio - lunghezza.corda * Cos(angolo)
    quota.sfera.distacco = altezza.gancio - lunghezza.corda

    ' --- CALCOLO PERIODO (Serie Ellittica) ---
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

    ' --- CALCOLO TRAIETTORIA ---
    v.tangenziale = Sqr(2 * G * (quota.sfera.iniziale - quota.sfera.distacco))
    t.caduta = Sqr(2 * quota.sfera.distacco / G)
    x = v.tangenziale * t.caduta
End Sub

Sub StampaCalcoli (lunghezza.corda, angolo.gradi, altezza.gancio, quota.sfera.iniziale, quota.sfera.distacco, T, t0, errP, v.tangenziale, t.caduta, x, q.suolo)

    Cls
    Line (1, 1)-(xDisplay - 1, yDisplay - 1), 10, B ' Bordo
    Line (0, q.suolo)-(xDisplay, q.suolo), 6 ' Suolo

    rigaTesto = q.suolo \ 16 + 2 ' Usa la scala per definire la posizione del testo

    Locate rigaTesto, 2: Print "Lunghezza della corda: "; Using "##.### m"; lunghezza.corda
    Locate , 2: Print "Angolo iniziale: "; Using "##.###ø"; angolo.gradi
    Locate , 2: Print "Altezza del gangio dal suolo: "; Using "##.### m"; altezza.gancio

    Locate , 2: Print "Periodo realistico (T): "; Using "##.### s"; T
    Locate , 2: Print "Periodo approssimato (T0): "; Using "##.### s"; t0
    Locate , 2: Print "Errore rispetto al periodo approssimato: "; Using "##.##%"; errP

    Locate , 2: Print Using "Quota relativa al punto di sospensione: ##.### m"; quota.sfera.iniziale
    Locate , 2: Print Using "Quota distacco: ##.### m"; quota.sfera.distacco
    Locate , 2: Print Using "Velocità orizzontale al distacco: ##.### m/s"; v.tangenziale
    Locate , 2: Print Using "Tempo di caduta (relativo): ##.### s"; t.caduta
    Locate , 2: Print Using "Distanza orizzontale percorsa con sgancio a 90°: ##.### m"; x

End Sub

Sub LoopAnimazione (lunghezza.corda, angolo.gradi, altezza.gancio, quota.sfera.distacco, v.tangenziale, T, t0, q.suolo)

    Const R = 10 ' Raggio base sfera (fisso per semplicità, ma scalabile)
    Dim As Double R.scaled, rProsp, omega, theta, dt, x.pix, y.pix, x0, y0, T.volo, Ti, tempo.di.attesa, theta.old
    Dim As Integer caduta, sgancio

    R.scaled = lunghezza.corda / 10 * scala ' Raggio sfera scalato
    omega = 0
    theta = angolo
    theta.old = theta ' Necessario per contare lo sgancio
    dt = .025 ' Passo temporale simulato
    caduta = 0

    Do
        Ti = Timer

        If caduta = 0 Then
            ' --- PENDOLO (Integrazione di Euler) ---
            alpha = -(G / lunghezza.corda) * Sin(theta)
            omega = omega + alpha * dt
            theta = theta + omega * dt

            ' Coordinate in pixel
            x.pix = xDisplay / 2 + lunghezza.corda * Sin(theta) * scala
            y.pix = 0 + lunghezza.corda * Cos(theta) * scala

            ' --- SGANCIO NATURALE ---
            naturale = (Rnd > .95 And Abs(theta) < .003)

            ' --- SGANCIO MANUALE ---
            manuale = _KeyDown(32) ' SPAZIO

            If naturale Or manuale Then
                v.tan = lunghezza.corda * omega ' Velocità tangenziale
                v.tanpx = v.tan * scala ' Velocità in pixel/s
                ' Decomposizione della velocità in orizzontale/verticale
                vx = v.tanpx * Cos(theta)
                vy = -v.tanpx * Sin(theta) ' Negativo perché y aumenta verso il basso
                ' Posizione di sgancio
                x0 = x.pix
                y0 = y.pix
                T.volo = 0
                caduta = 1
            End If

            ' --- PROFILO (Effetto di Profondità) ---
            x.prof = lunghezza.corda * scala + xDisplay / 2 + 2 * R.scaled
            ampiezzaX = lunghezza.corda * scala
            dist = (x.pix - xDisplay / 2) / ampiezzaX ' Distanza da 0 a 1 dal centro
            rProsp = R.scaled - Abs(dist) * R.scaled / 2 ' Raggio prospettico

            ' Disegno Pendolo
            Circle (xDisplay / 2, 0), R.scaled / 2, 10 ' Gancio Frontale
            Line (xDisplay / 2, 0)-(x.pix, y.pix), 11 ' Corda Frontale
            Circle (x.pix, y.pix), R.scaled, 14 ' Sfera Frontale

            ' Disegno Profilo
            Circle (x.prof, 0), R.scaled / 2, 10 ' Gancio Profilo
            Line (x.prof, 0)-(x.prof, y.pix), 11 ' Corda Profilo
            Circle (x.prof, y.pix), rProsp, 14 ' Sfera Profilo (raggio variabile)

        Else
            ' --- CADUTA PARABOLICA ---
            T.volo = T.volo + dt
            x.pix = x0 + vx * T.volo
            y.pix = y0 + vy * T.volo + .5 * G * scala * T.volo ^ 2

            ' Impatto col suolo
            If y.pix >= q.suolo - R.scaled Then
                y.pix = q.suolo - R.scaled
                Circle (x.pix, y.pix), R.scaled, 12
                Circle (x.prof, y.pix), R.scaled, 4 'rProsp, 4
                Exit Do
            End If

            ' --- PROFILO DURANTE LA CADUTA ---
            x.prof = lunghezza.corda * scala + xDisplay / 2 + 2 * R.scaled

            ' Raggio prospettico durante la caduta
            dist = (x.pix - xDisplay / 2) / (lunghezza.corda * scala)
            rProsp = R.scaled - Abs(dist) * R.scaled / 2

            ' Disegno della sfera nel profilo
            Circle (x.prof, y.pix), rProsp, 14

            Circle (x.pix, y.pix), R.scaled, 14
            PSet (x.pix, y.pix) ' Traccia traiettoria

        End If

        ' --- SINCRONIZZAZIONE ---
        tempo.di.attesa = dt - (Timer - Ti)
        If tempo.di.attesa > 0 Then _Delay tempo.di.attesa

        ' --- CANCELLAZIONE FRAME PRECEDENTE ---
        If caduta = 0 Then
            Line (xDisplay / 2, 0)-(x.pix, y.pix), col.sfondo ' Corda Frontale
            Line (x.prof, 0)-(x.prof, y.pix), col.sfondo ' Corda Profilo
            Circle (x.prof, y.pix), rProsp, col.sfondo ' Sfera Profilo
        End If
        Circle (x.pix, y.pix), R.scaled, col.sfondo ' Sfera Frontale
        Circle (x.prof, y.pix), rProsp, col.sfondo

        ' --- TELEMETRIA DINAMICA ---
        Locate 2, 2: Print Using "Angolo attuale: ##.### rad"; theta
        Locate 3, 2: Print Using "Quota relativa: ##.### m"; lunghezza.corda * Cos(theta)

    Loop Until InKey$ = Chr$(27)
End Sub

