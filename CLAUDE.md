# Workspace Animazioni Stile Apple — ArtCraft + Premiere Pro + After Effects

Questo progetto integra **34 skill** in `.claude/skills/` per creare schemi e grafiche animate **stile Apple Keynote / WWDC**, completamente **modificabili direttamente dentro l'app scelta** (ArtCraft, After Effects o Premiere Pro).

## Regola di Default: Passa sempre da ArtCraft (EffectCraft) + Stile Editoriale Crema
**Se l'utente chiede uno schema, una grafica animata o un'animazione senza specificare il programma o lo stile, usa SEMPRE:**
1. **App di default:** **ArtCraft (`effectcraft`)** → crea un progetto nativo **`.ecproj`** (via `effectcraft-cli` / MCP `effectcraft`) con **livelli reali e modificabili** (Text Layers, Shape Layers arrotondati, connettori/frecce, keyframe fluidi) così l'utente può aprire il `.ecproj` dentro **EffectCraft** e modificare testi, posizioni, colori e tempi a mano.
2. **Stile visivo di default:** **`editorial-grid-diagram`** (carta millimetrata crema `#FDF9EB` + griglia `#EAE2CC`, container tratteggiato, card nere `#000000` per Input/Output, card arancione `#FA8224` per l'elemento Hero, card antracite `#3E3E40` per gli step intermedi, mini-badge sui connettori e frecce continue/tratteggiate).
   *(Se l'utente chiede esplicitamente dark mode / Keynote scuro, usa `apple-explainer-aesthetic`.)*
3. Su richiesta, esporta il render da EffectCraft (MP4 o con canale alpha) per montarlo in **FilmCraft** o **Adobe Premiere Pro**, oppure esporta `.aep`.
*(Usa Remotion, Animated Diagrams o After Effects solo quando l'utente li richiede esplicitamente.)*

## Altre modalità disponibili (solo su richiesta esplicita)

### Modalità 1 — ArtCraft 100% Modificabile in App (EffectCraft / AniCraft / FilmCraft / VectorCraft)
Usa `effectcraft`, `anicraft`, `filmcraft`, `vectorcraft`, `artcraft` + `apple-explainer-aesthetic`:
- **Motion Graphics & Schemi editabili:** Usa **`effectcraft`** (via `effectcraft-cli` o MCP `effectcraft`) per creare progetti nativi **`.ecproj`** con composizioni, livelli testo reali, shape layer arrotondati, keyframe e curve morbide stile Apple — che l'utente apre e modifica liberamente dentro **EffectCraft** (e può anche esportare/importare `.aep` o renderizzare con sfondo trasparente per FilmCraft/Premiere).
- **Animazioni 2D vettoriali:** Usa **`anicraft`** per animazioni vettoriali 2D modificabili direttamente in AniCraft.
- **Montaggio timeline:** Usa **`filmcraft`** per montare direttamente sulla timeline di FilmCraft.
- **Grafiche/Icone vettoriali:** Usa **`vectorcraft`** per creare asset SVG puliti stile Apple.

### Modalità 2 — After Effects → Premiere Pro (`.aep` / `.mogrt` 100% Modificabili)
Usa `ae-editable-project` + `apple-explainer-aesthetic`:
- Genera script ExtendScript (`.jsx`) che costruiscono in After Effects livelli reali e separati pronti per **Dynamic Link** o **`.mogrt`** in Premiere Pro.

### Modalità 3 — Controllo diretto di Premiere Pro via MCP (`premiere_pro`)
Usa `premiere-pro-mcp` + `edit-premiere-project` per importare clip, piazzarle sulla timeline attiva, animare keyframe nativi e aggiornare `.mogrt`.

### Modalità 4 — Render rapido (Remotion & Animated Diagrams)
Usa `apple-explainer-aesthetic` + `remotion-motion-graphics` / `explainer-video` / `animated-diagrams` per esportare al volo MP4 o ProRes 4444 trasparenti.

## Direzione Estetica Obbligatoria (Stile Apple)
Segui sempre `apple-explainer-aesthetic`:
- **Minimalismo & Aria:** Almeno 35–45% di spazio vuoto, max 1 concetto per volta, testi brevi (2–5 parole per nodo), leggibili anche da smartphone.
- **Materiali Premium:** Dark Keynote (`#0A0A0C`, card `#16161A`, bordi `1px solid rgba(255,255,255,0.10)`) oppure Light Editoriale (`#F5F5F7`, card `#FFFFFF` con ombre ambient morbide). Max 1–2 accenti (`#2997FF` / `#0071E3`, `#30D158`, `#FF9F0A`) solo sul nodo attivo.
- **Tipografia & Icone:** `Inter` / `SF Pro Display`, tracking stretto sui titoli (`-0.03em`), icone vettoriali pulite (mai emoji).
- **Movimento Apple:** Curve fluide e solide (niente rimbalzi giocattolosi né interpolazioni lineari), **focus dimming** sui nodi non attivi (`opacity: 28%`), frecce curve disegnate progressivamente.
- **Zero AI-Slop:** Vietati gradienti viola/neon generici, glow pacchiani o schermate affollate.
- **Lingua:** Testi ed etichette sempre in **italiano**, salvo diversa richiesta.
