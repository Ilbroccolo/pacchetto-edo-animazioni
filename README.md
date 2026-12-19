# Pacchetto Completo per Edo — ArtCraft + Premiere Pro + After Effects (Stile Apple)

Ciao Edo! Questo pacchetto mette insieme **tutto in uno** (**34 skill + MCP**), compatibile sia con la suite gratuita open-source **ArtCraft** (EffectCraft, FilmCraft, AniCraft, VectorCraft) sia con **Adobe Premiere Pro & After Effects**!

---

## Usarlo con ArtCraft (100% modificabile direttamente dentro l'app!)

**ArtCraft** è la suite creativa open-source gratuita in Rust con:
- **EffectCraft** → animazioni, schemi e motion graphics (come After Effects) — file `.ecproj` **100% modificabili in app**
- **FilmCraft** → montaggio video su timeline (come Premiere Pro)
- **AniCraft** → animazione 2D vettoriale
- **VectorCraft** → grafiche e diagrammi vettoriali

### Come scaricare e collegare ArtCraft (3 minuti)
1. Vai su **[https://getartcraft.com](https://getartcraft.com)** e scarica **ArtCraft Launcher** (per Mac o Windows).
2. Dal Launcher installa con 1 click **EffectCraft**, **FilmCraft** e **AniCraft** (e scarica le rispettive CLI `effectcraft-cli`, `filmcraft-cli`, `anicraft-cli` dalla pagina download di getartcraft.com per farle pilotare direttamente da Claude via MCP).
3. Lancia il nostro installer:
   - **Mac / Linux:** `./installa-mac-linux.sh`
   - **Windows:** doppio click su `installa-windows.bat`
   Lo script installa automaticamente tutte le **34 skill** (incluse tutte le skill ufficiali di ArtCraft) e **collega in automatico gli MCP di EffectCraft / FilmCraft / AniCraft** in Claude Code!

### Prompt pronti per creare animazioni MODIFICABILI dentro ArtCraft
* **Schema stile Apple modificabile in EffectCraft:**
  > Usando le skill `effectcraft` e `apple-explainer-aesthetic`, crea un progetto EffectCraft (`.ecproj`, 1920x1080, 30fps, 15 secondi, dark mode Apple) con uno schema in 4 step: [STEP 1, STEP 2, STEP 3, STEP 4]. Crea livelli di testo veri, card arrotondate separate, frecce animate e keyframe fluidi con focus dimming, così posso aprire il progetto dentro EffectCraft e modificare testi, posizioni e tempi quando voglio.

* **Animazione 2D vettoriale modificabile in AniCraft:**
  > Usando `anicraft` e `apple-explainer-aesthetic`, crea un'animazione 2D vettoriale pulitissima di [CONCETTO] salvata come progetto modificabile in AniCraft.

* **Montaggio diretto in FilmCraft:**
  > Usando `filmcraft`, importa le mie clip e gli schemi renderizzati da EffectCraft e montali sulla timeline di FilmCraft.

---

## Usarlo con Adobe Premiere Pro & After Effects

Il pacchetto include anche tutto per Adobe:
- **`premiere-pro-mcp/`** + 2 skill (`premiere-pro-mcp`, `edit-premiere-project`) → controlla Premiere Pro direttamente da Claude.
- **`ae-editable-project`** → crea progetti After Effects (`.aep` / `.jsx`) 100% editabili da portare in Premiere via **Dynamic Link** o **`.mogrt`**.
- **Remotion + Explainer + Animated Diagrams** → render rapidi in MP4 o ProRes 4444 trasparenti.

### Setup 1 volta dentro Premiere Pro
1. *(Solo Mac)* `Premiere Pro > Impostazioni > Plugin` → abilita **Plugin UXP > Abilita modalità sviluppatore** e riavvia.
2. `Finestra > Estensioni > MCP Bridge (CEP)` → Temp Directory `/tmp/premiere-mcp-bridge` (Mac) o `%TEMP%\premiere-mcp-bridge` (Windows) → **Save Configuration** → **Start Bridge**.

### Prompt pronto per After Effects → Premiere Pro
> Usando `ae-editable-project` e `apple-explainer-aesthetic`, genera uno script After Effects (`.jsx`) che crea una composizione 1920x1080 (dark mode Apple) con uno schema in 4 step: [STEP 1..4], con livelli testo editabili, card arrotondate, frecce con Trim Paths e curve Easy Ease, così lo modifico e lo porto in Premiere Pro via Dynamic Link o `.mogrt`.

---

## Prerequisiti (solo la prima volta)
- **Node.js (v18+)** → https://nodejs.org
- **Claude Code** → `npm install -g @anthropic-ai/claude-code`
