# Pacchetto Completo per Edo — Animazioni Stile Apple + Premiere Pro MCP

Ciao Edo! Questo pacchetto mette insieme **tutto in uno**:
1. **Premiere Pro MCP (`premiere-pro-mcp/`)** — collega Claude **direttamente dentro Adobe Premiere Pro** per importare clip, piazzarle sulla timeline, gestire effetti, tagli e template `.mogrt`.
2. **25 Skill pronte (`.claude/skills/`)** — per creare **schemi, diagrammi e grafiche animate in stile Apple Keynote / WWDC** (estetica pulitissima, zero effetto "template AI") e buttarli direttamente nella tua timeline di Premiere Pro.

---

## Cosa c'è dentro
- **`premiere-pro-mcp/`** + 2 skill (`premiere-pro-mcp`, `edit-premiere-project`) → controllo diretto di Adobe Premiere Pro da Claude.
- **`apple-explainer-aesthetic`** → impone l'estetica stile Apple Keynote (spazio vuoto, tipografia SF Pro/Inter, glass/matte card, focus dimming sul nodo attivo, zero gradienti neon pacchiani).
- **`remotion-dev/skills`** (14 skill ufficiali) → animazioni in React, sottotitoli, mappe, audio, render e **video trasparenti**.
- **`haidrrrry/claude-remotion-skill`** (`remotion-motion-graphics`) → fisica a molla e animazioni di livello professionale.
- **`iart-ai/explainer-video-skills`** (6 skill: `explainer-video`, `diagram-animation`, `whiteboard-animation`, `isometric-animation`, `repo-launch-video`, `wrapped-video`).
- **`omkamal/animated-diagrams-skill`** (`animated-diagrams`) → diagrammi SVG animati con zoom/pan di camera.

---

## Come farlo partire (1 volta sola)

### Passo 1 — Prerequisiti
- **Node.js (v18+)** → https://nodejs.org (versione LTS)
- **Claude Code** → da terminale:
  ```bash
  npm install -g @anthropic-ai/claude-code
  ```

### Passo 2 — Lancia l'installer automatico
- **Su Mac / Linux:** apri il Terminale in questa cartella e lancia:
  ```bash
  ./installa-mac-linux.sh
  ```
- **Su Windows:** fai doppio click su **`installa-windows.bat`**.

Lo script in automatico:
1. Installa tutte le **25 skill** in Claude Code.
2. Compila e installa il pannello **MCP Bridge (CEP)** dentro Adobe Premiere Pro.
3. Collega il server MCP **`premiere_pro`** a Claude Code (e Claude Desktop).

### Passo 3 — Attiva il Bridge dentro Premiere Pro (1 volta sola)
1. *(Solo su Mac)* Apri `Premiere Pro > Impostazioni > Plugin` → abilita **Plugin UXP > Abilita modalità sviluppatore** e riavvia Premiere Pro.
2. In Premiere Pro apri **`Finestra > Estensioni > MCP Bridge (CEP)`**.
3. Imposta `Temp Directory`:
   - **Mac:** `/tmp/premiere-mcp-bridge`
   - **Windows:** `%TEMP%\premiere-mcp-bridge`
4. Clicca **`Save Configuration`** → poi **`Start Bridge`** → poi **`Test Connection`**.

### Passo 4 — Avvia Claude e prova subito!
Con il tuo progetto aperto su Premiere Pro, apri il terminale e scrivi:
```bash
claude
```
Primo test per verificare che Premiere Pro sia collegato:
> Controlla la connessione con Premiere Pro e dimmi il nome del progetto e della sequenza aperta.

---

## Prompt pronti (Crea l'animazione + mettila in Premiere Pro!)

### 1. Schema stile Apple + inserimento automatico in Timeline
> Crea uno schema animato stile Apple Keynote (dark mode, 1920x1080, 30fps, 15 secondi) che spiega in 4 step: [STEP 1, STEP 2, STEP 3, STEP 4]. Usa `apple-explainer-aesthetic` e `remotion-motion-graphics`, con focus dimming sul nodo attivo e frecce curve disegnate progressivamente. Esportalo in MP4 e poi importalo e piazzalo sulla mia timeline attiva di Premiere Pro al minuto `01:20` su traccia `V2`.

### 2. Box / Callout TRASPARENTE sopra di te mentre parli
> Seguendo `apple-explainer-aesthetic`, crea un box animato in stile Apple glassmorphism con titolo "[TITOLO]" e 3 punti chiave che compaiono ogni 2 secondi. Esportalo in ProRes 4444 (`.mov`) con sfondo trasparente e inseriscilo automaticamente su traccia `V2` in Premiere Pro al secondo `45`.

### 3. Diagramma grande con camera che segue la spiegazione
> Usa `apple-explainer-aesthetic` e `animated-diagrams` per creare un diagramma di flusso su sfondo chiaro `#F5F5F7` che spiega [ARGOMENTO], con la camera che fa zoom morbido su ogni nodo. Esportalo in MP4 1080p e importalo nel bin del mio progetto Premiere Pro.

### 4. Modifica diretta di un `.mogrt` / titolo già in Premiere Pro
> Ispeziona la sequenza aperta in Premiere Pro, trova i template `.mogrt` sulla traccia `V2` e aggiorna i testi dei capitoli con: [ELENCO CAPITOLI].
