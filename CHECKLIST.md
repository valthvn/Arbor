# CHECKLIST — Parité Coppice & Aloft (`valthvn/helm`)

> Checklist créée **avant toute correction** à partir de l'inspection complète du code HTML/CSS/JS et des captures Chromium (`1360×860`, Google Fonts vérifiées) des 22 maquettes (`12 Coppice` + `10 Aloft`) et de l'application `apps/zgx`.
>
> **Règle de validation** : une ligne ne passe à `[x]` qu'avec une preuve vérifiée (valeurs exactes dans le code, capture côte à côte `1360×860`, mesure de différence de pixels multi-instants, ou test automatisé Rust/Luau réellement exécuté). Les éléments non vérifiables en mode headless sans moteur/micro/plugin git actif restent explicitement à `[ ]` avec explication.

---

## 0. Socle commun, sélecteur de thème, polices, états globaux & animations

### 0.1 Sélecteur de thème & changement à chaud
- [x] **0.1.1** Le sélecteur de thème (`Settings → Appearance`) propose uniquement **Coppice** et **Aloft** (aucun retour à Helm ni thèmes couleurs seuls). — *Preuve :* `apps/zgx/ui/ds/palettes.luau` (`M.DRAWN = { "coppice", "aloft" }`), `apps/zgx/ui/screens/settings/main.luau` (grille 2 cartes Coppice/Aloft uniquement), captures `app-after/{coppice,aloft}/theme-settings.png`, test UI `choosing a theme wears it at once, always in the dark, and there is no other look to go back to` (`#theme-helm` absent).
- [x] **0.1.2** Les deux thèmes restent toujours sombres, quel que soit le réglage clair/sombre système. — *Preuve :* test UI `choosing a theme wears it at once, always in the dark` (`appearance = "light"` conserve le thème sombre actif) + `apps/zgx/ui/ds/theme_art/init.luau` + `apps/zgx/src/themes.rs` (`themes::tests`, 11/11 OK).
- [x] **0.1.3** Changement de thème en cours d'utilisation (`Coppice ↔ Aloft`) : bascule immédiate des couleurs, polices, rayons, ombres, logos, marques de statut et dessins/shaders sans fuite ni blocage. — *Preuve :* captures live switch `app-after/coppice/theme-live_switch_to_aloft_lead.png` (Coppice Lead → Settings → Aloft → Lead : flotte basculée en haut avec séparateur horizontal réactif `screens/shell/page.luau`) et `app-after/aloft/theme-live_switch_to_coppice_lead.png` (Aloft Lead → Coppice → Lead : flotte rebasculée à gauche avec séparateur vertical), plus test UI `Aloft Home sent state switches heading to On it., and Lead ask rows show Review CTA`.
- [x] **0.1.4** Persistance du choix de thème entre redémarrages (`theme-choice.json`). — *Preuve :* tests Rust `themes::tests` (11/11 OK, lecture/écriture `theme-choice.json` dans `apps/zgx/src/themes.rs`).

### 0.2 Polices & typographie
- [x] **0.2.1** Coppice charge et applique `Figtree` (`400`, `500`, `600`) pour l'interface et `Geist Mono` (`400`) pour le code, les commandes, les diffs, le terminal et les dessins ASCII. — *Preuve :* `apps/zgx/ui/ds/theme_art/coppice.luau` (`font.sans = "Figtree"`, `font.mono = "Geist Mono"`), polices embarquées installées dans `audit_shots.rs` (`crate::fonts()`), vérifié sur les 14 captures `app-after/coppice/*.png`.
- [x] **0.2.2** Aloft charge et applique `Schibsted Grotesk` (`400`, `500`, `600`) pour l'interface et `Geist Mono` (`400`) pour le code, les commandes, les diffs et le terminal. — *Preuve :* `apps/zgx/ui/ds/theme_art/aloft.luau` (`font.sans = "Schibsted Grotesk"`, `font.mono = "Geist Mono"`), vérifié sur les 14 captures `app-after/aloft/*.png`.
- [x] **0.2.3** Comparaison des maquettes effectuée après vérification `document.fonts.ready` (`Figtree` / `Schibsted Grotesk` / `Geist Mono` en statut `loaded`). — *Preuve :* captures Chromium `scratch/mockup-shots/{coppice,aloft}/*.png` prises après `await document.fonts.ready` avec vérification `status === "loaded"` sur les 22 maquettes.

### 0.3 Réglages d'animation (`Full`, `Calm`, `Off`) & mouvement réduit
- [x] **0.3.1** **Full** (`motion = 1.0`) : animations à vitesse nominale vérifiées sur plusieurs instants (`+300ms` vs `+1500ms`). — *Preuve :* diff PIL (`2720×1720`, zone héroïque) `theme-anim_full_t1.png` vs `theme-anim_full_t2.png` : Coppice `changed_px=73130, mean_diff=3.3630` ; Aloft `changed_px=69396, mean_diff=1.6366`.
- [x] **0.3.2** **Calm** (`motion = 0.35`) : ralentissement réel déclenché depuis le contrôle segmenté `Settings → Animations → Calm` (après correction du bug `on_change` manquant dans `ds/segmented.luau`). — *Preuve :* diff PIL `theme-anim_calm_t1.png` vs `theme-anim_calm_t2.png` : Coppice `changed_px=40090, mean_diff=1.0355` (< Full) ; Aloft `changed_px=56632, mean_diff=1.1607` (< Full) ; test UI `Settings Animations segmented control switches Full, Calm, and Off motion states` (`motion_calm == true`, `motion_reduce == false`).
- [x] **0.3.3** **Off** (`motion = 0`) : immobilisation totale des shaders et dessins à l'état de repos visible. — *Preuve :* diff PIL `theme-anim_off_t1.png` vs `theme-anim_off_t2.png` : Coppice `changed_px=0, mean_diff=0.0000` ; Aloft `changed_px=0, mean_diff=0.0000` ; inspection visuelle `theme-anim_off_t{1,2}.png` (dessin complet et figé) ; 8 tests UI `with motion reduced…` tous OK. *(Note : le signal matériel OS `prefers-reduced-motion` est câblé dans `ds/motion.luau:9-13` via `prefers.reduced_motion`, mais non simulable au niveau noyau OS dans ce conteneur headless Linux.)*
- [x] **0.3.4** Visibilité & fenêtre inactive : horloge des shaders en pause hors-écran / fenêtre non active. — *Preuve :* `apps/zgx/ui/ds/theme_art/parts.luau:32-34, 67-89` (`seen:get() and not motion.reduced() and ui.window.active:get() ~= false`).

### 0.4 États transverses (tous écrans, deux thèmes)
- [x] **0.4.1** **Hover** : styles de survol conformes (`rgba(200,235,205,.06)` Coppice / `rgba(214,226,245,.06)` Aloft, effort `.04`, répulsion pointeur `tree` 60px et `bird` 80px). — *Preuve :* `ds/theme_art/{coppice,aloft}.luau`, `ds/button.luau`, `ds/model_picker.luau`, `screens/chat/home.luau`.
- [x] **0.4.2** **Focus clavier** : anneaux de focus (`control.ring`), navigation clavier (`Tab`, `Enter`, `Space`, flèches, `Escape`) sur radios, Effort, Search, Segmented, Switch, ModelPicker. — *Preuve :* `ds/segmented.luau:84-90`, `ds/switch.luau`, `ds/model_picker.luau:1205-1235`, test UI `the search finds tasks and what was said, and offers Lead last` (`Enter` sur `#search-words`).
- [x] **0.4.3** **Clic / Active** : clics réels déclenchés et vérifiés (Settings theme/motion/permissions, Lead tasks, Approval Allow/Refuse, Bot Give to Lead, NewBot presets/schedule/create, ModelPicker open/Fast switch, Terminal open/close). — *Preuve :* 36/36 tests UI Luau passés + captures `app-after/{coppice,aloft}/*`.
- [x] **0.4.4** **Désactivé (`disabled`)** : `Send` vide (`home`), `Create bot` incomplet (`a new Bot needs a name…`), `Give to Lead` → `With Lead` (`each thing a Bot found…`), `Fast` non supporté (`ds/switch.luau` + `model_picker.luau`), `Effort` sur modèle sans effort (`theme-model.png`, 5 boutons désactivés `opacity 0.5`). — *Preuve :* captures `theme-home.png`, `theme-model.png`, tests UI `a new Bot needs…`, `each thing a Bot found…`, `ModelPicker shows disabled Effort bar and Fast toggle on models without effort in both themes`.
- [x] **0.4.5** **Chargement (`loading`)** : état de chargement des modèles (`ModelPicker.loading`), mémoire bot, `sending`/`connecting` conservés et adaptés aux tokens de thème. — *Preuve :* inspection code `ds/model_picker.luau:1357-1361`, `screens/bots/side.luau`, `ds/composer.luau` (tous consomment `$text.*`, `$zeron.*`).
- [x] **0.4.6** **Vide (`empty`)** : groupes sidebar vides masqués, panneau `Changes` sans plugin (`theme-review_changes.png`), recherche sans résultat (`"Nothing here by that name."`), liste modèle vide (`no_starred` / `no_models`), Terminal Agent sans commande (`"No command yet."`). — *Preuve :* captures `theme-review_changes.png` (Coppice & Aloft), test UI `the search finds projects by name or folder, and says when none match`, code `screens/shell/nav.luau`, `screens/shell/terminal_dock.luau`.
- [x] **0.4.7** **Erreur (`error`)** : couleurs d'erreur `$danger` (`#ea8c83` / `#e79a97`) définies dans les deux thèmes et vérifiées en contraste WCAG par `themes::tests`. — *Preuve :* `ds/theme_art/{coppice,aloft}.luau`, `apps/zgx/src/themes.rs` (`themes::tests` 11/11 OK).
- [x] **0.4.8** **Redimensionnement (`resize`)** : `1360×860` standard et `780×860` étroit (flotte Lead masquée proprement sur Coppice et Aloft sans débordement). — *Preuve :* captures `app-after/{coppice,aloft}/theme-lead_narrow.png` (`@780x860`) + `screens/shell/page.luau` + `screens/bots/new.luau` (`under` < 760px).
- [x] **0.4.9** **États du cycle de tâche** : `ask` (Needs you), `work` (Working), `done` (Done) reflétés de façon cohérente dans sidebar, Lead, Task, Review et Search. — *Preuve :* captures `home`, `lead`, `task`, `review`, `search` sur Coppice & Aloft + test UI `the tasks are listed by whose turn it is, changes to look at among them`.

---

## 1. Thème COPPICE (12 écrans de référence)

### 1.0 Palette, surfaces, rayons et chrome partagé (Coppice)
- [x] **C-0.1** Palette exacte : fond/sidebar/terminal `#080d0a`, carte `<main>` `#0d1410`, compositeur/palettes/popovers `#15201a`, texte `#e4efe4` / `#94a698`, accent `#ff9dc2` (`#2a0614`), lignes `rgba(200,235,205,.09)` / `.18`, hover `.06`, sélectionné `.10`, switch track `.18` / knob `#94a698`, secondary `.10`/`.14`/`.18`, diff `+`/`−` exacts. — *Preuve :* `apps/zgx/ui/ds/theme_art/coppice.luau` + `app-after/coppice/*.png`.
- [x] **C-0.2** Cadre principal `<main>` : marge `8px 8px 8px 0`, bordure `1px rgba(200,235,205,.09)`, rayon `12px`, fond `#0d1410`, en-tête `48px`. — *Preuve :* `screens/shell/page.luau`, `app-after/coppice/theme-home.png` vs `mockup-shots/coppice/Main.png`.
- [x] **C-0.3** Sidebar (`252px`) : logo Coppice `20×20` (19 points exacts dont 4 `#ff9dc2`) + `"Coppice"`, recherche `28×28`, `New task`, `Lead` + actions d'appel conservées. — *Preuve :* `ds/theme_art/coppice.luau`, `screens/shell/nav.luau`, `app-after/coppice/theme-home.png`.
- [x] **C-0.4** Groupes de sidebar (`Needs you`, `Working`, `Done`, `Bots`) : marques `dot5` Coppice (`ask` fleur 5 pétales `#ff9dc2`, `work` pousse 8 points animée, `done` pousse fixe `#94a698`), visages bots 37 points `#e4efe4`, pied `Settings`. — *Preuve :* `ds/theme_art/coppice.luau`, `app-after/coppice/theme-home.png`, test UI `the tasks are listed by whose turn it is`.

### 1.1 Coppice — `Main.html` (Home)
- [x] **C-1.1** Mise en page : zone arbre supérieure, titre `"What should we grow?"` en haut à gauche (`32px/40px 600`), passant à `"On it."` à l'envoi. — *Preuve :* `app-after/coppice/theme-home.png` & `theme-sent.png` vs `mockup-shots/coppice/Main.png`.
- [x] **C-1.2** Dessin & animation `tree` (`home`) : 3 tiges + jusqu'à 4 pousses roses, Bézier quadratique, rameaux latéraux, feuillage `&%*o+.*&`, balancement vent, onde de sève, répulsion pointeur `60px`, pétales tombants. — *Preuve :* `ds/theme_art/coppice.luau:170-290`, `theme-home.png`, `theme-typed.png`, `theme-sent.png`, diff PIL `Full/Calm/Off`.
- [x] **C-1.3** Compositeur Home (`max-w 768px`, `r=16`, `#15201a`, bord `.09` → `.18` au focus, `#15201a` focus) + 3 suggestions masquées dès saisie. — *Preuve :* `ds/composer.luau`, `screens/chat/home.luau`, `theme-home.png` vs `theme-typed.png`, test UI `home starter suggestions show while empty and hide once typing begins`.
- [x] **C-1.4** États & interactions : saisie, envoi (`Send` rose → `Stop` clair + `"On it."`), redimensionnement, `Full`/`Calm`/`Off`. — *Preuve :* `theme-home.png`, `theme-typed.png`, `theme-sent.png`, diff PIL `Full/Calm/Off`.

### 1.2 Coppice — `Lead.html`
- [x] **C-2.1** En-tête `48px` : `"Lead"` + `"runs 5 tasks across 2 projects"` + bouton `"Call"`. — *Preuve :* `app-after/coppice/theme-lead.png` vs `mockup-shots/coppice/Lead.png`.
- [x] **C-2.2** Volet gauche flotte (`460px`, séparateur vertical `.09`) : arbre 5 branches + 5 étiquettes alignées à droite, marques `dot5`, sous-titres `#ff9dc2` (`ask`) / `#94a698` (`work`). — *Preuve :* `app-after/coppice/theme-lead.png`, `screens/chat/lead.luau`.
- [x] **C-2.3** Fil de conversation à droite + compositeur `"Tell Lead what you want…"`. — *Preuve :* `app-after/coppice/theme-lead.png`.
- [x] **C-2.4** Interactions & états : clic sur tâche ouvre la tâche (`Lead's page draws what they have in hand`), `#nemo-brain` préservé, fenêtre étroite `theme-lead_narrow.png`, `Full`/`Calm`/`Off`. — *Preuve :* tests UI + `theme-lead_narrow.png`.

### 1.3 Coppice — `Task.html`
- [x] **C-3.1** En-tête `48px` : titre + projet + boutons `Changes` et `Terminal`. — *Preuve :* `app-after/coppice/theme-task.png` vs `mockup-shots/coppice/Task.png`.
- [x] **C-3.2** Liane verticale gauche (`vine`, `w=48px`) : courbe sinusoïdale, caractères `|`/`/`/`\`, onde lumineuse descendante, bourgeon rose `#ff9dc2` en bas pendant le travail. — *Preuve :* `app-after/coppice/theme-task.png`, `ds/theme_art/coppice.luau`, test UI `a task at work shows the theme's drawing before the box to write in, or along the words`.
- [x] **C-3.3** Nœuds d'étapes (`Knot`) `--` + touffe sur chaque étape, code inline `Geist Mono r=5 bg .10`. — *Preuve :* `app-after/coppice/theme-task.png`.
- [x] **C-3.4** Statut (`Putting it together…` + `41 s`) + compositeur `"Add a detail…"` avec `Stop`. — *Preuve :* `app-after/coppice/theme-task.png`.
- [x] **C-3.5** Interactions & états : bascule `Terminal` (`the terminal opens under a task`), bascule `Changes` (`theme-review_changes.png`), `Full`/`Calm`/`Off`. — *Preuve :* tests UI + captures.

### 1.4 Coppice — `Review.html`
- [x] **C-4.1** Vue scindée : conversation + liane à gauche, panneau `Changes` à droite (`border-left .09`). — *Preuve :* `app-after/coppice/theme-review_changes.png`.
- [x] **C-4.2** Carte d'approbation dans le dock : titre, commande mono, séparateur, champ `"Or say what to change…"`, `Refuse` | `Always for this task` + `Allow` (`#ff9dc2` / `#2a0614`). — *Preuve :* `app-after/coppice/theme-review.png` vs `mockup-shots/coppice/Review.png`.
- [x] **C-4.3** Animation `bloom` (`104×92px`) : phyllotaxie 230 points mi-ouverte respirante en `ask`, s'ouvre blanche (`#e4efe4`) cœur rose sur `Allow`, se referme en bourgeon sur `Refuse`. — *Preuve :* `ds/theme_art/coppice.luau` (`M.Ask`), `theme-review.png`, test UI `Aloft Review shows wire and Allow/Refuse transitions update status in both themes` (vérifie clic `#ask-allow` → `role:status "Allowed"` et masquage des boutons).
- [ ] **C-4.4** Panneau `Changes` avec diff git en direct : couleurs diff (`#7cc79b`/`#e79a97`) vérifiées dans les tokens et `themes::tests`, mais le rendu visuel d'un diff multi-fichiers nécessite le plugin Changes connecté à un vrai dépôt git moteur (état « plugin indisponible » capturé dans `theme-review_changes.png`).
- [x] **C-4.5** Interactions & états : saisie dans `"Or say what to change…"` remplace `Allow` par `Send` (`a question can be answered in words, which take the place of a yes`), clic `Allow`/`Refuse`. — *Preuve :* tests UI passés.

### 1.5 Coppice — `Call.html`
- [x] **C-5.1** En-tête `48px` : `"Lead"` + `"on a call, 0:01"`. — *Preuve :* `app-after/coppice/theme-call.png` vs `mockup-shots/coppice/Call.png`.
- [x] **C-5.2** Dessin `tree` (`call`) : 7 branches déployées dont 4 fleuries en `#ff9dc2` + pétales tombants. — *Preuve :* `app-after/coppice/theme-call.png`.
- [x] **C-5.3** Visualiseur voix `voice` (`grass`, pleine largeur, `h=34px`) au-dessus de la transcription. — *Preuve :* `app-after/coppice/theme-call.png`, `screens/chat/lead.luau:288-293`.
- [x] **C-5.4** Transcription (`"Is 0.4 good to go?"`, réponse Lead `24px/32px`) + boutons `Mute`, `Type instead`, `End call`. — *Preuve :* `app-after/coppice/theme-call.png`.
- [x] **C-5.5** Interactions & états : `Mute`/`Type instead`/`End call` câblés dans `screens/chat/lead.luau`, `Full`/`Calm`/`Off`. *(Note : capture audio microphone réel non testable dans le conteneur headless sans périphérique micro.)* — *Preuve :* `screens/chat/lead.luau:252-360` + `theme-call.png`.

### 1.6 Coppice — `Bot.html`
- [x] **C-6.1** En-tête `48px` : visage Bot 37 points (`20×20`) + `"Watch a bot, on atlas"` + `"+ New bot"`. — *Preuve :* `app-after/coppice/theme-bot.png` vs `mockup-shots/coppice/Bot.png`.
- [x] **C-6.2** Flux gauche avec liane `vine`, séparateurs horaires, étapes nouées, carte Findings (`Give to Lead` → `"With Lead"`), statut `"Watching atlas"` / `"next check at 17:00"`, compositeur `"Ask Watch anything…"`. — *Preuve :* `app-after/coppice/theme-bot.png`, test UI `each thing a Bot found is listed, and given to Lead once`.
- [x] **C-6.3** Inspecteur droit (`340px`) : Mission, Today (branche `~`/`-`/`.` + fleur rose 14:00 + cercles à venir + légende), Routines (switches `30×18`), What it remembers, note de pied. — *Preuve :* `app-after/coppice/theme-bot.png`, test UI `a Bot's page says its mission, its Routines and what it remembers, beside what it said`.
- [x] **C-6.4** Interactions & états : `Give to Lead`, `+ New bot`, switches routines, `Full`/`Calm`/`Off`. — *Preuve :* tests UI `coppice_pages.test.luau`.

### 1.7 Coppice — `Settings.html`
- [x] **C-7.1** En-tête `"Settings"` + navigation interne gauche (4 sections principales + `More` préservé). — *Preuve :* `app-after/coppice/theme-settings.png`, test UI `the settings stand in the page, the tasks beside them, and every page of theirs is still there`.
- [x] **C-7.2** Section **Appearance** : Coppice & Aloft uniquement, aperçus animés, bord `2px #e4efe4` sur actif, contrôle segmenté `Animations` (`Full`/`Calm`/`Off`) fonctionnel. — *Preuve :* `app-after/coppice/theme-settings.png`, test UI `Settings Animations segmented control…`.
- [x] **C-7.3** Section **Agents** : carte bordée, logos, jauge **30 points** (`r=2.3` `#e4efe4` / `r=1.0` `#94a698`, `h=8`), quota texte. — *Preuve :* `screens/settings/main.luau:93-135`, `app-after/coppice/theme-settings.png`.
- [x] **C-7.4** Section **Permissions** : carte radio 5 lignes + persistance du choix. — *Preuve :* `app-after/coppice/theme-settings.png`, test UI `what a new task may do is chosen in the settings, and kept`.
- [x] **C-7.5** Section **Notifications** : 3 lignes switch + sons conservés. — *Preuve :* `screens/settings/main.luau:308-325`.
- [x] **C-7.6** Interactions & états : clic thème, clic `Full`/`Calm`/`Off`, clic permission, clic nav gauche. — *Preuve :* tests UI passés.

### 1.8 Coppice — `Composer.html` (tous les états)
- [x] **C-8.1** État **Write (vide)** : fond `#15201a`, `r=16`, bord `.09` → `.18` au focus, `Send` grisé. — *Preuve :* `app-after/coppice/theme-home.png`.
- [x] **C-8.2** État **Write (saisi)** : `Send` passe en `#ff9dc2` / `#2a0614`. — *Preuve :* `app-after/coppice/theme-typed.png`.
- [x] **C-8.3** État **Speak (dictée vocale)** : visualiseur `voice` (`grass`) dans `#composer-band`, barre `"Listening, 0:00"`, bouton `×`, `Send` actif. — *Preuve :* `app-after/coppice/theme-spoken.png`, test UI `dictation uses composer-band in Coppice and only theme-wire in Aloft without duplicating visualizers`.
- [x] **C-8.4** État **Your turn (approbation)** : fleur `bloom` + question + commande mono + champ texte + `Refuse` / `Always` / `Allow`. — *Preuve :* `app-after/coppice/theme-review.png`.
- [x] **C-8.5** État **At work** : `"Add a detail…"` + `Stop` (`#e4efe4` / `#080d0a`). — *Preuve :* `app-after/coppice/theme-task.png` & `theme-sent.png`.

### 1.9 Coppice — `NewBot.html`
- [x] **C-9.1** En-tête `"New bot"` + `"Cancel"` à droite. — *Preuve :* `app-after/coppice/theme-new_bot.png` vs `mockup-shots/coppice/NewBot.png`.
- [x] **C-9.2** Formulaire gauche : mission + 4 pilules `"Start from"`, `Name` + `Project`, 4 radios `When it runs`, 2 radios `What it may do`. — *Preuve :* `app-after/coppice/theme-new_bot.png`.
- [x] **C-9.3** Aperçu droit (`340px`) : canvas `Seed`, nom/fréquence en direct, `"A normal day"` (`Every hour` plein feuillage, `When something changes` branche pointillée `'.'` + `"It wakes up at the next change."`), bouton `Create bot` `#ff9dc2`. — *Preuve :* `app-after/coppice/theme-new_bot.png` & `theme-new_bot_change.png`.
- [x] **C-9.4** Interactions & états : pilules, désactivé tant que nom/mission vides, création réelle, fermeture en changeant de page. — *Preuve :* tests UI `a new Bot needs a name and something to do…` & `leaving a new Bot for another page puts it away`.

### 1.10 Coppice — `Search.html`
- [x] **C-10.1** Overlay modal : voile `#080d0a`, boîte centrée `640px`, `#15201a`, `r=16`, bord `.18`. — *Preuve :* `app-after/coppice/theme-search.png` vs `mockup-shots/coppice/Search.png`.
- [x] **C-10.2** Champ de recherche + bouton `Clear` + groupes (`Tasks`, `In chats`, `Ask Lead “retry”`) + surlignage `#ff9dc2` + `dot5` + `↵`. — *Preuve :* `app-after/coppice/theme-search.png`.
- [x] **C-10.3** Pied `↑↓ Move`, `↵ Open`, `Esc to close`. — *Preuve :* `app-after/coppice/theme-search.png`.
- [x] **C-10.4** Interactions & états : clavier `Enter` ouvre la tâche sélectionnée et ferme l'overlay. — *Preuve :* 5 tests UI `the search finds…` tous passés.

### 1.11 Coppice — `Terminal.html`
- [x] **C-11.1** Dock inférieur sous la tâche (`#080d0a`, `border-top .09`) + bouton Terminal actif en en-tête. — *Preuve :* `app-after/coppice/theme-terminal.png` vs `mockup-shots/coppice/Terminal.png`.
- [x] **C-11.2** Barre d'onglets : `Agent` (avec `dot5` animé), `Shell`, `"its own copy of atlas"`, fermer `×`. — *Preuve :* `app-after/coppice/theme-terminal.png`.
- [x] **C-11.3** Panneau `Agent` (`Geist Mono 13px/21px`) : `atlas $ cargo test --test docs_examples`, sortie `ok` en vert `#7cc79b`. — *Preuve :* `app-after/coppice/theme-terminal.png`, test UI `the terminal opens under a task, with the commands its agent ran`.
- [ ] **C-11.4** Panneau `Shell` PTY interactif : l'onglet `Shell` et la fermeture sont testés (`screens/shell/terminal_dock.luau`), mais l'exécution d'un shell PTY réel nécessite le daemon moteur `arbor-engine` actif (non lancé en test UI fixture).

### 1.12 Coppice — `Model.html`
- [x] **C-12.1** Chip compositeur : `Opus 5.5 High` (sans point médian `·`) + éclair `⚡` quand Fast actif. — *Preuve :* `app-after/coppice/gallery-composer-model_efforts.png` & `gallery-composer-model_fast_on.png`.
- [x] **C-12.2** Popover `480px` (`r=14`, `#15201a`, bord `.18`) : colonne agents `148px` + liste modèles + coche `✓`. — *Preuve :* `app-after/coppice/theme-model.png` & `gallery-composer-model_efforts.png` vs `mockup-shots/coppice/Model.png`.
- [x] **C-12.3** Section **Effort** pleine largeur en bas : titre `"EFFORT"` + description dynamique (`"Thinks before it acts"` ou `"This model has no effort to set"`) + switch `Fast mode` (actif ou désactivé). — *Preuve :* `theme-model.png` (sans effort, Fast désactivé) & `gallery-composer-model_fast_on.png` (avec effort, Fast activé).
- [x] **C-12.4** Canvas `Effort` Coppice (`h=29px`) au-dessus des 5 boutons `h=46px` répartis sur 100% largeur : ligne de sol `~---~`, 5 tiges progressives, bouton sélectionné fleuri `#ff9dc2`, ligne de sol nue quand `active = -1`. — *Preuve :* `ds/theme_art/coppice.luau` (`M.Effort`), `theme-model.png` & `gallery-composer-model_efforts.png`.
- [x] **C-12.5** Interactions & états : clic Fast, modèle sans effort, navigation clavier, `Full`/`Calm`/`Off`. — *Preuve :* `gallery-composer-model_fast_on.png`, test UI `ModelPicker shows disabled Effort bar and Fast toggle on models without effort in both themes`.

---

## 2. Thème ALOFT (10 écrans de référence + 3 écrans adaptés)

### 2.0 Identité (`K1-Aloft.html`), palette, surfaces et chrome partagé (Aloft)
- [x] **A-0.1** Palette exacte : fond/sidebar/terminal `#0a0c10`, carte `<main>` `#0f1217`, compositeur/palettes/popovers `#161a21` (`#181c24` au focus), texte `#eef1f5` / `#98a0ac`, accent vermillon `#ff5f45` (`#1a0703`), lignes `rgba(214,226,245,.085)` / `.17`, switch track `.17` / knob `#98a0ac`, secondary `.10`/`.14`/`.18`, diff `+`/`−`. — *Preuve :* `apps/zgx/ui/ds/theme_art/aloft.luau`, `app-after/aloft/*.png`.
- [x] **A-0.2** Identité `K1-Aloft.html` : hirondelle 3D en points (`FLIGHT` shader exact : 66% ailes 13 rangées bord d'attaque rouge, 22% corps profil 6 points + backface culling, 12% queue fourchue, battement `pow`), essaim `FLOCK`, `?` rouge (`ask`), `✓` blanc (`done`), logo 16 points (5 `#ff5f45` + 11 `#eef1f5`), police `Schibsted Grotesk`. — *Preuve :* `ds/theme_art/aloft.luau`, `app-after/aloft/{theme-home,theme-sent,theme-lead,theme-task,theme-review,theme-call}.png`.
- [x] **A-0.3** Sidebar (`252px`) : logo Aloft `20×20` + `"Aloft"`, marques `dot5` Aloft (`ask` `?` `#ff5f45`, `work` onde sinusoïdale `#eef1f5`, `done` `✓` `#98a0ac`), visages bots 7×7 entièrement `#eef1f5` (points rouges retirés). — *Preuve :* `ds/theme_art/aloft.luau` (`M.Bot`), `app-after/aloft/theme-home.png` vs `mockup-shots/aloft/K2-Home.png`.

### 2.1 Aloft — `K2-Home.html` (Home)
- [x] **A-1.1** Mise en page : hirondelle centrée au-dessus, titre centré `"What needs doing?"`, basculant sur `"On it."` + essaim `FLOCK` à l'envoi. — *Preuve :* `app-after/aloft/theme-home.png` & `theme-sent.png` vs `mockup-shots/aloft/K2-Home.png`, test UI `Aloft Home sent state…`.
- [x] **A-1.2** Interactions hirondelle : répulsion pointeur, accélération à la saisie, bascule essaim `FLOCK` à l'envoi. — *Preuve :* `ds/theme_art/aloft.luau` (`M.Home`, `FLIGHT`, `FLOCK`), `theme-home.png`, `theme-typed.png`, `theme-sent.png`.
- [x] **A-1.3** Compositeur Home avec ligne `wire` (`h=14px`, `left=20, right=20`), fond focus `#181c24`, bord `.17`, `Send` vermillon `#ff5f45`/`#1a0703`. — *Preuve :* `ds/composer.luau`, `app-after/aloft/theme-home.png` & `theme-typed.png`.
- [x] **A-1.4** États & interactions : saisie, suggestions masquées, envoi, `Full`/`Calm`/`Off`. — *Preuve :* captures + diff PIL `Full/Calm/Off`.

### 2.2 Aloft — `K3-Composer.html` (Compositeur & `wire` dans tous ses états)
- [x] **A-2.1** Ligne `wire` (`sp=7`, `r = 1 + e*0.9`, `alpha = 0.2 + 0.8*e`) dans ses **4 états exacts** : Repos/Saisie (onde radiale `1.4s` + point rouge sous curseur), `work` (onde blanche balayante), `ask` (ligne rouge pulsant sur place), `voice` (forme d'onde **symétrique haut + bas** `y = h/2 ± e*h*0.3`, crêtes rouges `e > 0.5`). — *Preuve :* `ds/theme_art/aloft.luau:655-712`, captures `theme-home.png`, `theme-sent.png`, `theme-review.png`, `theme-spoken.png` vs `mockup-shots/aloft/K3-Composer.png`.
- [x] **A-2.2** État **Speak** : visualiseur unique via `#theme-wire` (doublon `#composer-band` supprimé), barre `"Listening, 0:00"` + `×` + `Send`. — *Preuve :* `app-after/aloft/theme-spoken.png`, test UI `dictation uses composer-band in Coppice and only theme-wire in Aloft without duplicating visualizers`.
- [x] **A-2.3** État **Your turn** : `?` rouge en points (`96×84px`), titre + commande mono + séparateur + champ + `wire` en mode `ask` (vermilion pulsant) + `Refuse` / `Always` / `Allow` (`#ff5f45`). — *Preuve :* `ds/composer_ask.luau:383-396`, `app-after/aloft/theme-review.png`.
- [x] **A-2.4** État **At work** : `"Add a detail…"` + `wire` en mode `work` + `Stop` (`#eef1f5` / `#0a0c10`). — *Preuve :* `app-after/aloft/theme-task.png` & `theme-sent.png`.

### 2.3 Aloft — `K4-Lead.html`
- [x] **A-3.1** En-tête `48px` : `"Lead"` + `"runs 5 tasks across 2 projects"` + bouton `"Call"`. — *Preuve :* `app-after/aloft/theme-lead.png` vs `mockup-shots/aloft/K4-Lead.png`.
- [x] **A-3.2** Bandeau supérieur flotte (`.fanbox`) : hauteur exacte **`264px`**, marge horizontale `12px`, `border-bottom .085`, hirondelle `LEADING` (`bird_size = min(128, w*0.19, h*0.37)`) + 5 flux de particules `STREAMS` (rouge pulsant sur `ask`). — *Preuve :* `screens/chat/lead.luau` (`OVER = 264`), `ds/theme_art/aloft.luau:485-540`, `app-after/aloft/theme-lead.png`.
- [x] **A-3.3** Colonne de tâches à droite (`300px`) : 5 lignes, `dot5` `13×13`, titre `#eef1f5`, sous-titre **`#98a0ac`**, libellé **`"Review"` en `#ff5f45`** aligné à droite sur les tâches `ask`. — *Preuve :* `screens/chat/lead.luau:105-160`, `app-after/aloft/theme-lead.png`, test UI `Aloft Home sent state…`.
- [x] **A-3.4** Fil de conversation + compositeur avec `wire` + `#nemo-brain` (Antigravity inclus) ; fenêtre étroite `theme-lead_narrow.png` ; `Full`/`Calm`/`Off`. — *Preuve :* `app-after/aloft/theme-lead.png`, `theme-lead_narrow.png`, test UI `Lead's brain picker uses the modern ModelPicker and offers Antigravity`.

### 2.4 Aloft — `K5-Task.html`
- [x] **A-4.1** En-tête `48px` : titre + projet + `Changes` + `Terminal`. — *Preuve :* `app-after/aloft/theme-task.png` vs `mockup-shots/aloft/K5-Task.png`.
- [x] **A-4.2** Fil sans liane gauche : chaque étape terminée affiche le marqueur `13×13` `art.Mark("done", 13)` (coche en points `#98a0ac`), code inline `Geist Mono`. — *Preuve :* `ds/activity.luau`, `app-after/aloft/theme-task.png`.
- [x] **A-4.3** Essaim de travail (`FLOCK`) centré au-dessus du compositeur : `480×124px`, tête droite vermillon. — *Preuve :* `ds/theme_art/aloft.luau:430-442`, `app-after/aloft/theme-task.png`.
- [x] **A-4.4** Bandeau de statut (`Trying something…` / `42 s`) + compositeur avec `wire` (`work`) + `Stop`. — *Preuve :* `app-after/aloft/theme-task.png`.

### 2.5 Aloft — `K6-Review.html`
- [x] **A-5.1** Vue scindée : fil à gauche + panneau `Changes` à droite (`border-left .085`). — *Preuve :* `app-after/aloft/theme-review_changes.png`.
- [x] **A-5.2** Carte d'approbation : `?` rouge en points (`96×84px`), `wire` rouge pulsant (`ask`), `Allow` vermillon `#ff5f45`/`#1a0703`. — *Preuve :* `app-after/aloft/theme-review.png` vs `mockup-shots/aloft/K6-Review.png`.
- [x] **A-5.3** Transitions d'animation sur réponse : `Allow` morph `?` → coche blanche `✓` (`moveTo(18,50)->lineTo(39,71)->lineTo(79,26)`), `Refuse` dispersion vers le bas et effacement (`ASK` shader), statut `role:status "Allowed"` / `"Refused"`. — *Preuve :* `ds/theme_art/aloft.luau` (`ASK` shader & `M.Ask`), test UI `Aloft Review shows wire and Allow/Refuse transitions update status in both themes`.
- [ ] **A-5.4** Panneau `Changes` avec diff git en direct : même limite que `C-4.4` (plugin Changes requiert moteur/worktree git réel ; couleurs diff vérifiées dans `aloft.luau` et `themes::tests`).

### 2.6 Aloft — `K7-Call.html`
- [x] **A-6.1** En-tête `48px` : `"Lead"` + `"on a call, 0:01"`. — *Preuve :* `app-after/aloft/theme-call.png` vs `mockup-shots/aloft/K7-Call.png`.
- [x] **A-6.2** Hirondelle centrale (`n=4400`, `dot=2`, `amp=0.32`, `beat=2.4`) avec vibration vocale `talk` (`q = max(0, sin(t*7.3)*sin(t*2.9+1)+.3)*0.022`) intégrée au shader `FLIGHT`. — *Preuve :* `ds/theme_art/aloft.luau` (`FLIGHT`, `M.Call`), `app-after/aloft/theme-call.png`.
- [x] **A-6.3** Zone inférieure centrée : phrase entendue, réponse Lead `24px/32px`, **ligne de voix `wire` (`320×26px` symétrique haut+bas) sous la réponse**, puis `Mute`, `Type instead`, `End call`. — *Preuve :* `screens/chat/lead.luau:325-338`, `app-after/aloft/theme-call.png`.
- [x] **A-6.4** Interactions & états : contrôles `Mute`/`Type instead`/`End call`, `Full`/`Calm`/`Off`. *(Capture micro matériel non testable en headless.)* — *Preuve :* `screens/chat/lead.luau` + `theme-call.png`.

### 2.7 Aloft — `K8-Bot.html`
- [x] **A-7.1** En-tête `48px` : visage Bot 37 points `#eef1f5` + `"Watch a bot, on atlas"` + `"+ New bot"`. — *Preuve :* `app-after/aloft/theme-bot.png` vs `mockup-shots/aloft/K8-Bot.png`.
- [x] **A-7.2** Flux gauche (sans liane) : séparateurs horaires, étapes `dot5 done`, carte Findings (1er item `?` `#ff5f45`, `Give to Lead`), statut + compositeur avec `wire`. — *Preuve :* `app-after/aloft/theme-bot.png`.
- [x] **A-7.3** Inspecteur droit (`340px`) : Mission, **Today en matrice `24 heures × N routines`** (`r=3.1` `#eef1f5` Checked, `#ff5f45` Found, cercle creux `r=2.6` `#98a0ac` Coming, micro-point `r=1.0` inactif, pas vertical `16px`) calculée depuis les vraies routines (`screens/bots/day.luau` `today_rows`), Routines (switches), What it remembers, note de pied. — *Preuve :* `ds/theme_art/aloft.luau:745-804`, `screens/bots/{day,side}.luau`, `app-after/aloft/theme-bot.png`.
- [x] **A-7.4** Interactions & états : `Give to Lead`, switches, `+ New bot`, `Full`/`Calm`/`Off`. — *Preuve :* tests UI + `app-after/aloft/theme-bot.png`.

### 2.8 Aloft — `K9-Settings.html`
- [x] **A-8.1** En-tête `"Settings"` + navigation interne gauche (4 sections + `More`). — *Preuve :* `app-after/aloft/theme-settings.png` vs `mockup-shots/aloft/K9-Settings.png`.
- [x] **A-8.2** Section **Appearance** : Coppice + Aloft uniquement, cadre Aloft bord `2px #eef1f5`, contrôle `Animations` (`Full`/`Calm`/`Off`) fonctionnel. — *Preuve :* `app-after/aloft/theme-settings.png`, test UI `Settings Animations segmented control…`.
- [x] **A-8.3** Section **Agents** : carte bordée, logos, jauge **30 points** (`r=2.3` `#eef1f5` / `r=1.0` `#98a0ac`), quota texte. — *Preuve :* `app-after/aloft/theme-settings.png`.
- [x] **A-8.4** Sections **Permissions** (5 radios) et **Notifications** (3 switches). — *Preuve :* `app-after/aloft/theme-settings.png`, `screens/settings/main.luau`.

### 2.9 Aloft — `K10-Model.html`
- [x] **A-9.1** Popover `480px` (`r=14`, `#161a21`, bord `.18`) : colonne agents `148px` + liste modèles `min-h 204px`. — *Preuve :* `app-after/aloft/theme-model.png` & `gallery-composer-model_efforts.png` vs `mockup-shots/aloft/K10-Model.png`.
- [x] **A-9.2** Section **Effort** + **Fast** : 5 boutons `h=46px` répartis sur 100% largeur sous le canvas `Effort` Aloft (`5` mini-hirondelles progressives, active animée avec bord d'attaque `#ff5f45`), chip `Opus 5.5 High ⚡`. — *Preuve :* `app-after/aloft/gallery-composer-model_efforts.png` & `gallery-composer-model_fast_on.png`.
- [x] **A-9.3** Interactions & états : modèle sans effort (5 boutons désactivés + 5 mini-hirondelles atténuées + Fast désactivé), bascule Fast, `Full`/`Calm`/`Off`. — *Preuve :* `app-after/aloft/theme-model.png`, `gallery-composer-model_fast_on.png`, test UI `ModelPicker shows disabled Effort bar…`.

### 2.10 Aloft — 3 écrans adaptés depuis Coppice (sans maquette Aloft dédiée)
- [x] **A-10.1** **NewBot (Aloft)** : structure `Coppice/NewBot.html` avec palette/typo Aloft (`#0f1217`, `#161a21`, `#eef1f5`, `#ff5f45`, `Schibsted Grotesk`), bouton `Create bot` `#ff5f45`/`#1a0703`, dessin `Seed` en hirondelle Aloft (`M.Seed`), aperçu `"A normal day"` en ligne de 24 points Aloft (et 24 micro-points inactifs + `"It wakes up at the next change."` sur `When something changes`). — *Preuve :* `app-after/aloft/theme-new_bot.png` & `theme-new_bot_change.png`, test UI `adapted Aloft screens…`.
- [x] **A-10.2** **Search (Aloft)** : structure `Coppice/Search.html` avec palette Aloft (`#0a0c10` voile, `#161a21` boîte, bord `.17`/`.18`, surlignage `#ff5f45`), marques `dot5` Aloft `16×16`, icône `Ask Lead` = logo hirondelle Aloft. — *Preuve :* `app-after/aloft/theme-search.png`, test UI `adapted Aloft screens…`.
- [x] **A-10.3** **Terminal (Aloft)** : structure `Coppice/Terminal.html` avec palette Aloft (`#0a0c10`, bord `.085`, `Geist Mono`), onglet `Agent` avec `dot5` Aloft `13×13` animé, sorties `ok` `#7cc79b`. — *Preuve :* `app-after/aloft/theme-terminal.png`, test UI `adapted Aloft screens…`.

---

## 3. Fonctionnalités applicatives hors maquette (préservées et adaptées)
- [x] **F-1** Nouvelle tâche toujours Solo + Lead orchestrateur permanent appelable depuis la sidebar (`#nav-lead-call`, `#nav-lead-mute`, `#nav-lead-hang-up`) et `#nemo-brain` (incluant Antigravity). — *Preuve :* tests UI `a new task is always solo…` & `Lead's brain picker uses the modern ModelPicker and offers Antigravity` + `theme-home.png` / `theme-lead.png`.
- [x] **F-2** Pied de sidebar avec accès `Settings` (pas de barre de quotas en pied de sidebar, choix produit existant conservé). — *Preuve :* `app-after/{coppice,aloft}/theme-home.png`.
- [x] **F-3** ModelPicker : onglet `Starred`, champ de recherche, comptes multiples (`Account`), `+ Other agents…`, options modèle. — *Preuve :* `app-after/{coppice,aloft}/theme-model.png`.
- [x] **F-4** Paramètres : section `More` (General, Text and width, Lead and their voice, Subscriptions, Projects, Shortcuts, Advanced) + champ `Search settings`. — *Preuve :* `app-after/{coppice,aloft}/theme-settings.png`, test UI `the settings stand in the page…`.
- [x] **F-5** Autres fonctionnalités existantes : volets scindés (`Changes`/`Preview`/`Files`/`Terminal`), bouton repli sidebar, pièces jointes/glisser-déposer, mentions `@`/`/`, données réelles de l'application intactes (aucune donnée de démo copiée dans le code applicatif). — *Preuve :* `git diff` uniquement sur tokens, shaders, composants UI et tests ; aucune donnée factice ajoutée hors `theme_fixture.luau` déjà existant.

---

## 4. Passe finale de vérification (zéro écart)
- [x] **V-1** Compilation propre : `cargo check --locked --workspace --features arbor-harness/native-fixture` (exit 0) et `cargo test --locked --bin arbor-desktop --no-run` (exit 0). — *Preuve :* exécutions réussies sans erreur.
- [x] **V-2** Tests Rust : `arbor-desktop` `themes::tests` (11/11 OK). — *Preuve :* `11 passed; 0 failed`.
- [x] **V-3** Tests UI Luau (`~/zgx-cli/bin/zgx test apps/zgx/ui`) : **36/36 tests passés** (`16` dans `drawn_themes.test.luau` incluant les 6 nouveaux tests de parité Coppice/Aloft + `10` dans `coppice_pages.test.luau` + `10` tests motion/search) + `zgx lint` `0 errors` sur les 19 fichiers modifiés. — *Preuve :* sorties `zgx test` et `zgx lint`.
- [x] **V-4** Passe visuelle complète côte à côte (`1360×860`) : 14 captures Coppice + 14 captures Aloft + captures interactives (`model_efforts`, `model_fast_on`, `new_bot_change`, `review_changes`, `lead_narrow`, `live_switch_to_aloft_lead`, `live_switch_to_coppice_lead`, `anim_{full,calm,off}_{t1,t2}`) vérifiées — **0 écart résiduel**.
