# Workspace Animazioni Stile Apple + Premiere Pro MCP

Questo progetto integra:
1. **25 skill** in `.claude/skills/` per creare grafiche animate e schemi **stile Apple Keynote / WWDC** + pilotare **Adobe Premiere Pro**.
2. **Server MCP `premiere_pro`** (`premiere-pro-mcp/`) per importare clip, piazzarle sulla timeline attiva, applicare effetti/transizioni e modificare `.mogrt` direttamente dentro Premiere Pro.

## Flusso End-to-End (Dall'idea direttamente in Timeline)
1. **Progetta & Anima:** Crea lo schema/grafica seguendo `apple-explainer-aesthetic` + `remotion-motion-graphics` / `explainer-video` / `animated-diagrams`.
2. **Esporta:**
   - Overlay trasparente sopra il video: **ProRes 4444 (`.mov`) con canale alpha** (`--codec=prores --prores-profile=4444 --image-format=png --pixel-format=yuva444p10le`).
   - Schemi/B-roll a schermo intero: **MP4 H.264 `1920x1080` `30fps`**.
3. **Inserisci in Premiere Pro via MCP:** Usa gli strumenti di `premiere_pro` (`premiere-pro-mcp` / `edit-premiere-project`) per importare il file renderizzato nel progetto aperto e posizionarlo sulla traccia richiesta (es. `V2`) al timecode indicato.

## Direzione Estetica Obbligatoria (Stile Apple)
Segui sempre la skill `apple-explainer-aesthetic`:
- **Minimalismo & Aria:** Almeno 35–45% di spazio vuoto, max 1 concetto per volta, testi brevi (2–5 parole per nodo), leggibili anche da smartphone.
- **Materiali Premium:** Dark Keynote (`#0A0A0C`, card `#16161A`, bordi `1px solid rgba(255,255,255,0.10)`) oppure Light Editoriale (`#F5F5F7`, card `#FFFFFF` con ombre ambient morbide). Max 1–2 accenti (`#2997FF` / `#0071E3`, `#30D158`, `#FF9F0A`) solo sul nodo attivo.
- **Tipografia & Icone:** `Inter` / `SF Pro Display`, tracking stretto sui titoli (`-0.03em`), icone vettoriali pulite (stile SF Symbols / Lucide, mai emoji).
- **Movimento Apple:** Curve fluide e solide (spring `{ damping: 200 }` o `cubic-bezier(0.22, 1, 0.36, 1)`), **focus dimming** sui nodi non attivi (`opacity: 0.28`), frecce curve disegnate progressivamente.
- **Zero AI-Slop:** Vietati gradienti viola/neon generici, glow pacchiani o schermate affollate.
- **Lingua:** Testi ed etichette sempre in **italiano**, salvo diversa richiesta.
