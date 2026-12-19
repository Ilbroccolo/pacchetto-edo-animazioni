# Pacchetto Completo per Edo — Animazioni Stile Apple + After Effects + Premiere Pro MCP

Ciao Edo! Questo pacchetto mette insieme **tutto in uno** (26 skill + server MCP):
1. **After Effects 100% Modificabile (`ae-editable-project`)** — Claude genera veri progetti **After Effects (`.aep` / `.jsx`)** con testi editabili, box, frecce e keyframe separati, che poi trascini in **Premiere Pro** via **Dynamic Link** o **`.mogrt`** (Grafica Essenziale) per modificare tutto direttamente sulla timeline!
2. **Premiere Pro MCP (`premiere-pro-mcp/`)** — collega Claude **direttamente dentro Adobe Premiere Pro** per importare clip, piazzarle sulla timeline, gestire keyframe nativi, tagli e `.mogrt`.
3. **Estetica Stile Apple Keynote (`apple-explainer-aesthetic`)** + **Remotion / Explainer / Animated Diagrams** — per creare schemi e grafiche pulitissime (zero effetto "template AI").

---

## Cosa c'è dentro (26 skill + MCP)
- **`ae-editable-project`** (da `AnmolChandiok/claude-after-effects-skill`) → converte e genera animazioni in progetti **After Effects (`.aep`) 100% editabili** (livelli testo, forme, precomp, camere e keyframe) pronti per Dynamic Link / `.mogrt` in Premiere Pro.
- **`premiere-pro-mcp/`** + 2 skill (`premiere-pro-mcp`, `edit-premiere-project`) → controllo diretto di Adobe Premiere Pro da Claude.
- **`apple-explainer-aesthetic`** → impone l'estetica stile Apple Keynote (spazio vuoto, tipografia SF Pro/Inter, glass/matte card, focus dimming sul nodo attivo, zero gradienti neon pacchiani).
- **`remotion-dev/skills`** (14 skill ufficiali) + **`remotion-motion-graphics`** → animazioni rapide e video trasparenti ProRes 4444.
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
- **Su Mac / Linux:**
  ```bash
  ./installa-mac-linux.sh
  ```
- **Su Windows:** doppio click su **`installa-windows.bat`**.

Lo script installa automaticamente tutte le **26 skill** in Claude Code, compila il pannello **MCP Bridge (CEP)** di Premiere Pro e registra il server MCP `premiere_pro`.

### Passo 3 — Attiva il Bridge dentro Premiere Pro (1 volta sola)
1. *(Solo su Mac)* `Premiere Pro > Impostazioni > Plugin` → abilita **Plugin UXP > Abilita modalità sviluppatore** e riavvia Premiere Pro.
2. In Premiere Pro apri **`Finestra > Estensioni > MCP Bridge (CEP)`**.
3. Imposta `Temp Directory`: `/tmp/premiere-mcp-bridge` (Mac) oppure `%TEMP%\premiere-mcp-bridge` (Windows).
4. Clicca **`Save Configuration`** → **`Start Bridge`** → **`Test Connection`**.

### Passo 4 — (Per After Effects) Abilita gli script (1 volta sola)
In After Effects: `Preferenze > Script ed espressioni` → spunta **"Consenti agli script di scrivere file e accedere alla rete"**.
Quando Claude genera uno script `.jsx`, in After Effects fai `File > Script > Esegui file script...` (oppure Claude lo lancia direttamente su Mac) e ti ritrovi **tutti i livelli e keyframe veri già pronti**, poi salvi il `.aep` e lo trascini in Premiere Pro (Dynamic Link) o esporti come `.mogrt`!

---

## Prompt pronti da copiare e incollare

### 1. Schema stile Apple 100% MODIFICABILE in After Effects → Premiere Pro
> Usando `ae-editable-project` e `apple-explainer-aesthetic`, genera uno script After Effects (`.jsx`) che crea una composizione 1920x1080 a 30fps (15 secondi, dark mode Apple) con uno schema in 4 step: [STEP 1, STEP 2, STEP 3, STEP 4]. Voglio livelli di testo veri e modificabili, card arrotondate, frecce animate con Trim Paths, curve Easy Ease fluide e focus dimming sul nodo attivo, così posso modificare tutto e portarlo in Premiere Pro via Dynamic Link o `.mogrt`.

### 2. Schema stile Apple rapido + inserimento diretto in Premiere Pro via MCP
> Usando `apple-explainer-aesthetic` e `remotion-motion-graphics`, crea uno schema animato di 15 secondi (1920x1080, dark mode Apple) su [ARGOMENTO], esportalo in MP4 e piazzalo sulla mia timeline attiva di Premiere Pro al minuto `01:20` su traccia `V2`.

### 3. Box / Callout TRASPARENTE sopra di te mentre parli
> Seguendo `apple-explainer-aesthetic`, crea un box animato Apple glassmorphism con titolo "[TITOLO]" e 3 punti chiave che compaiono ogni 2 secondi. Esportalo in ProRes 4444 (`.mov`) trasparente e inseriscilo automaticamente su traccia `V2` in Premiere Pro al secondo `45`.

### 4. Modifica testi / `.mogrt` direttamente sulla timeline di Premiere Pro
> Ispeziona la sequenza aperta in Premiere Pro, trova i template `.mogrt` sulla traccia `V2` e aggiorna i testi dei capitoli con: [ELENCO CAPITOLI].
