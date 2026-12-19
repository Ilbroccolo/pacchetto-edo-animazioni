---
name: editorial-grid-diagram
description: Stile visivo editoriale tecnico ad alto contrasto (stile Mistral / carta millimetrata crema + card nere/antracite/arancione + container tratteggiato + frecce con gomiti arrotondati e mini-badge sui connettori). Attivala come stile di default per creare schemi, architetture, flussi e video-spiegazioni in EffectCraft, Remotion o SVG.
---

# Editorial Grid Diagram Aesthetic (Stile Carta Millimetrata Crema & High-Contrast)

Applica questo design system quando costruisci schemi di processo, architetture, workflow e video-spiegazioni. È uno stile **editoriale, pulitissimo, tecnico e immediatamente riconoscibile**.

## 1. Sfondo — Carta Millimetrata Crema
- **Base:** Crema caldo `#FDF9EB` (oppure `#FEFBF0`), mai bianco freddo `#FFFFFF`.
- **Griglia:** Linee sottili (`1px`) ortogonali color sabbia caldo `#EAE2CC` con passo regolare (`80px` su canvas `1920x1080`), opacità discreta così guida l'occhio senza sporcare il frame.

## 2. Gerarchia delle Card (Tile Quadrate / Rettangolari Arrotondate)
- **Angoli:** `border-radius: 12px–14px` sulle card principali, `26px–32px` sul contenitore di gruppo tratteggiato, `6px–8px` sui mini-badge sui connettori.
- **Card Input / Output (Start & End, es. "Task", "Answer"):**
  - Sfondo nero pieno `#000000`, testo bianco `#FFFFFF` allineato in alto a sinistra (`20–24px`), icona geometrica/pixel bianca in basso a destra.
- **Card Hero / Motore Principale (Accent):**
  - Sfondo arancione caldo vibrante `#FA8224` con icona/simbolo nero pieno centrato. Usane **massimo una** per schermata come punto focale.
- **Card Step / Elaborazione (Nodi intermedi):**
  - Sfondo grigio antracite `#3E3E40` (o `#444446`), testo bianco `#F5F5F7` allineato in alto a sinistra + piccola icona geometrica bianca in basso a destra, oppure icona bianca centrata pulita (es. globo, `{ }`, ingranaggio, database).
- **Mini-badge sui connettori (Payload / Documenti / `...`):**
  - Piccole card crema `#FEFBF0` (`68×78px` o `68×68px`) con bordo sottile scuro `1.5px solid #4A4A4C` e icone/righe nere minimali, posizionate direttamente sopra le frecce per mostrare il "pacchetto dati" che passa da un nodo all'altro.

## 3. Container di Gruppo & Connettori
- **Container di gruppo:** Grande rettangolo arrotondato con sfondo trasparente e bordo **tratteggiato** (`1.5px–2px` colore `#7A766B`) che racchiude il flusso operativo centrale.
- **Connettori principali (Ingresso/Uscita):** Linee **continue** nere (`#1A1A1A`, `2px`) con **gomiti a 90° arrotondati** (curve di Bézier morbide) e punte a V aperta minimali (`>` / `v`).
- **Connettori interni & diramazioni:** Linee **tratteggiate** nere (`#222222`, `2px`) che collegano gli step orizzontali e si fondono sotto il flusso verso l'uscita finale.

## 4. Animazione per Video-Spiegazioni (EffectCraft / Remotion)
- **Ritmo narrativo:**
  1. Sfondo a griglia + card `Task` in alto (entrata morbida con Easy Ease).
  2. La linea d'ingresso si disegna da `Task` verso il container tratteggiato, appare il mini-badge documento.
  3. Si accende il container tratteggiato + la card arancione Hero.
  4. Gli step interni appaiono in sequenza da sinistra a destra (`Card → Freccia → Mini-badge → Card`), con micro-slide verticale (`+18px → 0`) e opacità `0 → 100%` con curve Easy Ease.
  5. Le linee tratteggiate inferiori convergono verso il basso e illuminano la card nera finale `Answer`.
- **Modificabilità in EffectCraft:** Ogni card, testo, icona, freccia e mini-badge deve essere un **livello separato** con nome chiaro (`Card_Task`, `Text_Task`, `Arrow_In`, `Box_Step1`, ecc.) così si sposta e si riscrive tutto a mano nella timeline.
