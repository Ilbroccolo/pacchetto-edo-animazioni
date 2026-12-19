# Workspace Animazioni Stile Apple + Premiere Pro MCP + After Effects

Questo progetto integra **26 skill** in `.claude/skills/` e il server MCP `premiere_pro` per creare schemi e grafiche animate **stile Apple Keynote / WWDC** in **3 modalità**, inclusa la modifica completa dei livelli in **After Effects** e **Premiere Pro**.

## Scegli la modalità giusta per ogni richiesta

### Modalità 1 — 100% Modificabile su Timeline (After Effects → Dynamic Link / `.mogrt` in Premiere Pro)
Usa `ae-editable-project` + `apple-explainer-aesthetic`:
- Genera uno script **ExtendScript (`.jsx`)** che costruisce dentro **After Effects** livelli reali e separati: **Text Layers editabili, Shape Layers arrotondati, frecce con Trim Paths, Easy Ease / curve bezier stile Apple, precomp pulite**.
- Salva come progetto `.aep` (per **Dynamic Link** diretto sulla timeline di Premiere Pro) oppure esponi i controlli in **Essential Graphics** per esportare un **`.mogrt`** modificabile direttamente dentro Premiere Pro.
- **Usa questa modalità per default** quando l'utente vuole modificare testi, box, posizioni o tempi direttamente dentro Adobe Premiere Pro / After Effects.

### Modalità 2 — Controllo diretto di Premiere Pro via MCP (`premiere_pro`)
Usa `premiere-pro-mcp` + `edit-premiere-project`:
- Importa asset, posiziona clip sulla timeline attiva, anima proprietà native (Posizione, Scala, Opacità, Effetti, Keyframe) e modifica i parametri dei `.mogrt` già presenti in sequenza.

### Modalità 3 — Render rapido video / overlay trasparente (Remotion & Animated Diagrams)
Usa `apple-explainer-aesthetic` + `remotion-motion-graphics` / `explainer-video` / `animated-diagrams`:
- Ideale quando vuoi velocità massima o grafiche complesse pronte al volo.
- Esporta in **ProRes 4444 (`.mov`) con canale alpha** (overlay trasparente su `V2`) oppure **MP4 H.264 `1920x1080` `30fps`**, poi inseriscilo automaticamente in Premiere via MCP.

## Direzione Estetica Obbligatoria (Stile Apple)
Segui sempre `apple-explainer-aesthetic`:
- **Minimalismo & Aria:** Almeno 35–45% di spazio vuoto, max 1 concetto per volta, testi brevi (2–5 parole per nodo), leggibili anche da smartphone.
- **Materiali Premium:** Dark Keynote (`#0A0A0C`, card `#16161A`, bordi `1px solid rgba(255,255,255,0.10)`) oppure Light Editoriale (`#F5F5F7`, card `#FFFFFF` con ombre ambient morbide). Max 1–2 accenti (`#2997FF` / `#0071E3`, `#30D158`, `#FF9F0A`) solo sul nodo attivo.
- **Tipografia & Icone:** `Inter` / `SF Pro Display`, tracking stretto sui titoli (`-0.03em`), icone vettoriali pulite (stile SF Symbols / Lucide, mai emoji).
- **Movimento Apple:** Curve fluide e solide (niente rimbalzi giocattolosi o interpolazioni lineari), **focus dimming** sui nodi non attivi (`opacity: 28%`), frecce curve disegnate progressivamente.
- **Zero AI-Slop:** Vietati gradienti viola/neon generici, glow pacchiani o schermate affollate.
- **Lingua:** Testi ed etichette sempre in **italiano**, salvo diversa richiesta.
