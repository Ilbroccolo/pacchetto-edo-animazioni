---
name: apple-explainer-aesthetic
description: Eleva drasticamente la qualità estetica di grafiche, schemi, diagrammi e video-spiegazioni applicando un design system stile Apple Keynote / WWDC / Linear. Attivala sempre quando crei schemi animati, infografiche, flowchart o overlay per video-spiegazioni su Premiere Pro.
---

# Apple Keynote & High-Craft Aesthetic for Animated Explainers

Applica sempre questi standard visivi quando crei schemi, diagrammi, card o animazioni per video-spiegazioni (con Remotion, SVG animati o explainer scenes). L'obiettivo è un'estetica **cinematografica, pulita, autorevole e immediatamente leggibile** — come una presentazione Apple Keynote o un video di divulgazione premium.

## 1. Regola d'oro: Spazio e Chiarezza
- **Aria (Whitespace):** Mantieni almeno il **35–45% del frame libero**. Uno schema affollato è uno schema fallito.
- **Un concetto per volta:** Non mostrare mai 10 box tutti insieme. Costruisci lo schema **progressivamente** seguendo il ritmo della spiegazione (1 nodo → connessione → nodo successivo).
- **Testo ultra-sintetico:** Max **2–5 parole per nodo/box**. Niente paragrafi o muri di testo sullo schermo.
- **Leggibilità mobile-first:** Anche su uno smartphone in verticale o piccolo, ogni testo deve leggersi al volo (titoli `56–76px`, label nodi `24–32px`, caption min `20px` su canvas `1920x1080`).

## 2. Palette & Materiali (Scegli Dark o Light — Mai mischiare a caso)

### Opzione A — Apple Dark Keynote (Default per video-spiegazioni)
- **Sfondo:** `#0A0A0C` o `#0D0D10` con un radial gradient ambientale impercettibile (`rgba(255,255,255,0.03)` al centro) per dare profondità senza distrarre.
- **Card / Nodi:** `#16161A` o glassmorphism discreto (`rgba(28, 28, 32, 0.85)` + `backdrop-filter: blur(20px)`).
- **Bordi:** Sottilissimi e precisi (`1px solid rgba(255, 255, 255, 0.10)`), con highlight top-edge appena accennato (`rgba(255, 255, 255, 0.16)`).
- **Testo:** Primario `#F5F5F7`, Secondario `#86868B`.

### Opzione B — Apple Editorial Light (Per look minimalista su fondo chiaro)
- **Sfondo:** `#F5F5F7` (grigio perla Apple, mai bianco puro abbagliante `#FFFFFF` su tutto lo schermo).
- **Card / Nodi:** `#FFFFFF` con ombre ambient ultra-morbide (`0 12px 40px rgba(0, 0, 0, 0.06)`, `0 2px 8px rgba(0, 0, 0, 0.03)`).
- **Bordi:** `1px solid rgba(0, 0, 0, 0.06)`.
- **Testo:** Primario `#1D1D1F`, Secondario `#6E6E73`.

### Accenti (Massimo 1 colore primario + 1 di stato)
- **Apple Blue:** `#2997FF` (su dark) / `#0071E3` (su light) — per il nodo attivo / flusso principale.
- **Emerald:** `#30D158` — per risultati positivi / output.
- **Amber:** `#FF9F0A` — per warning / passaggi critici.
- **Soft Red:** `#FF453A` — per errori / colli di bottiglia.
- Usa l'accento **solo sull'elemento di cui si sta parlando in quel secondo**. Tutto il resto resta neutro.

## 3. Tipografia & Geometria
- **Font:** `Inter`, `SF Pro Display`, `-apple-system`, `Plus Jakarta Sans`. Per codice/numeri usa `JetBrains Mono` o `SF Mono` con `font-variant-numeric: tabular-nums`.
- **Tracking:** Titoli grandi con letter-spacing negativo (`-0.03em`), micro-etichette uppercase con letter-spacing arioso (`+0.08em`, opacità 60%).
- **Angoli arrotondati (Squircle feel):** `border-radius: 18px–24px` sulle card principali, `10px–12px` su badge e tag.
- **Griglia & Allineamento:** Ogni nodo deve rispettare una griglia rigida (multipli di `8px`, padding interno generoso `24px–32px`, gap uniformi `32px–48px`).
- **Connettori & Frecce:** Curve di Bézier fluide o linee ortogonali con angoli smussati (`radius 12px`), spessore pulito (`2.5px–3px`), frecce minimaliste. Anima sempre il tracciato con `stroke-dashoffset`.

## 4. Coreografia del Movimento (Apple Motion Feel)
- **Mai lineare, mai rimbalzoso:** Usa curve Apple eleganti e controllate:
  - Remotion spring consigliato: `{ damping: 200 }` (critically damped, fluido e solido) oppure `{ mass: 0.8, stiffness: 130, damping: 20 }`.
  - CSS/GSAP easing consigliato: `cubic-bezier(0.22, 1, 0.36, 1)` (ease-out quintic morbido).
- **Entrate raffinate:** Combina micro-movimento (`translateY: 16px → 0` o `scale: 0.96 → 1`), `opacity: 0 → 1`, e opzionalmente un leggerissimo `blur(6px → 0)`. Stagger tra elementi: `4–7 frame` (`120–220ms`).
- **Focus Dimming (Fondamentale negli schemi lunghi):** Quando la spiegazione passa al nodo B, i nodi non attivi scendono dolcemente a `opacity: 0.28` e `scale: 0.98`, mentre il nodo attivo si illumina con bordo accento e ombra morbida.
- **Camera morbida:** Nei diagrammi grandi, usa pan & zoom dolci per accompagnare lo sguardo dello spettatore invece di rimpicciolire tutto fino a renderlo illeggibile.

## 5. Vietato (Anti-AI-Slop Checklist)
Prima di consegnare o renderizzare una scena, verifica che NON ci siano:
- Gradienti viola/ciano/magenta generici da template AI.
- Glow neon eccessivi o ombre dure/scure (`box-shadow` sporche).
- Emoji usate come icone al posto di icone vettoriali pulite (usa SVG minimali stile SF Symbols / Lucide con stroke `1.75px`).
- Elementi che entrano tutti nello stesso istante.
- Testi che toccano i bordi del box o sovrapposizioni tra frecce ed etichette.
