# Workspace Animazioni Stile Apple — ArtCraft + Premiere Pro + After Effects

Questo progetto integra **34 skill** in `.claude/skills/` per creare schemi e grafiche animate **stile Apple Keynote / WWDC**, completamente **modificabili direttamente dentro l'app scelta** (ArtCraft, After Effects o Premiere Pro).

## Modalità disponibili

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
