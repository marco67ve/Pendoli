# Pendulum Physics: A 20-Year Evolution (1988-2008)

Questo repository documenta l'evoluzione di un software di simulazione fisica dedicato al **pendolo reale** (oscillazioni di grande ampiezza), sviluppato originariamente nel **1988** e ripreso/potenziato nel **2008**.

Il progetto esplora il calcolo del periodo tramite l'integrale ellittico completo di prima specie e la visualizzazione grafica delle traiettorie di distacco.

##  Evoluzione Tecnica

###  Fase 1: L'era DOS (1988)
Sviluppato in **Microsoft QuickBASIC 4.5** per macchine con CPU 286.
* **Focus:** Accuratezza matematica e ottimizzazione per hardware limitato.
* **Grafica:** Passaggio dall'ASCII art alla **VGA (640x480)** a 16 colori (SCREEN 12).
* **Fisica:** Implementazione della serie di Taylor per approssimare il periodo $T$:
  $$T = 2\pi \sqrt{\frac{L}{g}} \left( 1 + \frac{1}{4}\sin^2\left(\frac{\theta_0}{2}\right) + \frac{9}{64}\sin^4\left(\frac{\theta_0}{2}\right) + \dots \right)$$

###  Fase 2: L'era Moderna (2008)
Aggiornamento per **QB64**, portando il progetto sui sistemi operativi moderni.
* **Focus:** Programmazione strutturata (`SUB`, `DECLARE`), modularità e UI avanzata.
* **Grafica:** Adattamento dinamico alla risoluzione del desktop e rendering 16:9.
* **Innovazioni:** * Simulazione multi-gravità (es. confronto Terra/Luna).
    * Vista "di profilo" con calcolo prospettico del raggio della sfera.
    * Tracciamento in tempo reale della telemetria.

---

##  Catalogo dei File

###  1988 - QuickBASIC 4.5 / DOS
| File | Descrizione |
| :--- | :--- |
| `PENDOLO1.BAS` | Prototipo testuale. Calcolo con serie di Taylor fino al 6° grado. |
| `PENDOLO2.BAS` | Iterazione numerica migliorata (10 termini) e output formattato. |
| `PENDOLO3.BAS` | Prima versione grafica VGA con animazione e calcolo traiettoria di caduta. |
| `PENDOLOK.BAS` | Utility per l'analisi della convergenza della serie ellittica su file `.dat`. |

###  2008 - QB64 / Modern OS
| File | Descrizione |
| :--- | :--- |
| `PENDOLO-QB64.BAS` | Porting iniziale con supporto per alte risoluzioni e scaling desktop. |
| `PENDOLO-QB64-doppio.BAS` | Simulazione simultanea di due pendoli con costanti di gravità differenti. |
| `PENDOLO-QB64-profilo.BAS` | Introduzione della doppia visuale (Frontale + Profilo) per analisi spaziale. |
| `PENDOLO-QB64-profilo-bis.BAS` | Versione definitiva: massima modularità e pulizia del codice. |

---

##  Autore
**Marco da Venezia** - *Sviluppatore e appassionato di fisica computazionale.*

---

##  **Licenza**
Software didattico libero.
Puoi usarlo, studiarlo, modificarlo e mostrarlo ai tuoi studenti.

---

