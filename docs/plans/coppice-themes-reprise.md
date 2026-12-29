# Reprendre le travail : Coppice, Pharos, Aloft

Tout ce qu'il faut savoir pour continuer sur un autre PC. Écrit le 29 décembre 2026.

- **Branche :** `claude/coppice-themes` (jamais directement sur `main`)
- **Pull request :** [#104](https://github.com/valthvn/helm/pull/104). Chaque push sur la branche la met à jour.

> **Le dépôt est public.** Les maquettes sont privées : ne mets ici ni leurs liens, ni leurs fichiers, ni infos personnelles, ni clés. Les liens des maquettes sont dans la conversation avec Claude.

## Où on en est

| Thème | État |
|---|---|
| **Coppice** (l'arbre et les fleurs) | Construit et comparé à la maquette, page par page. **Pas encore testé ni validé par toi.** |
| **Pharos** (le phare) | Première version, on peut le choisir. Le travail « exactement comme la maquette » n'est pas commencé. |
| **Aloft** (l'oiseau rouge) | Pareil que Pharos. |

L'ancien thème de base de Helm n'est plus proposé. Il reste les trois nouveaux, Coppice par défaut.

### L'ordre décidé

1. Faire le paquet Linux de Coppice. (Fait.)
2. Tu l'installes, tu testes, tu dis ce qui ne va pas, on corrige.
3. **Seulement quand tu as validé Coppice**, on passe à Pharos.
4. Même chose ensuite pour Aloft.

## Ce qui reste à faire

### 1. Le paquet Linux de Coppice

Fait le 29 décembre 2026 (version `0.3.39-dev.2`), à tester. Le tout premier paquet (`dev.1`) est **ancien** : il lui manque les animations et les dernières corrections. Pour en refaire un après une correction, voir les commandes plus bas.

### 2. Ce qui diffère encore de la maquette, dans Coppice

- **La durée de chaque étape (« 24 s »)** n'est pas affichée, car Helm ne l'enregistre pas. Il faudrait ajouter un champ facultatif aux messages sauvegardés (`MessagePart::Tool`, dans `crates/doc/src/parts.rs`). **À décider par toi**, car ça touche aux données enregistrées.
- Les nœuds de la branche apparaissent d'un coup, pas au moment où la branche les atteint.
- Le retour à la ligne équilibré des textes (`text-wrap: pretty`) n'existe pas dans zgx, la bibliothèque qui dessine l'interface.
- La boîte de message de Lead n'a pas la pastille « Supervised ».
- La recherche montre des fichiers seulement quand le projet en a qui correspondent.
- L'app garde des choses absentes de la maquette, car ce sont de vraies fonctions : la ligne « Pull requests », les boutons de fenêtre sous Linux, l'œil au survol.

### 3. Pas vérifié en vrai dans Coppice

- L'appel avec Lead, avec un vrai micro et une vraie voix.
- La partie notifications des réglages.
- L'app sur un vrai écran avec une vraie carte graphique : tout a été vu sur un écran virtuel, donc la fluidité des animations reste à juger.

### 4. Pharos

La maquette a été analysée, mais rien n'est codé. Le plan détaillé est à la fin de ce fichier.

### 5. Aloft

À analyser puis à faire. Un détail à ne pas oublier : à l'envoi, les points du texte écrit rejoignent le vol d'oiseaux.

## Installer sur l'autre PC

```sh
git clone https://github.com/valthvn/helm.git
cd helm
git checkout claude/coppice-themes
```

Sous Linux (Ubuntu ou Debian), il faut Rust (<https://rustup.rs>) et :

```sh
sudo apt install build-essential clang cmake pkg-config git mold rsync \
  libxkbcommon-dev libxkbcommon-x11-dev libwayland-dev libx11-dev libxcb1-dev \
  libx11-xcb-dev libfontconfig1-dev libfreetype-dev libasound2-dev libvulkan-dev \
  libwebkit2gtk-4.1-dev libjson-glib-dev libssl-dev mesa-vulkan-drivers
```

Sur Mac et Windows, voir `apps/zgx/README.md` (sur Mac, il faut en plus Zig 0.16).

### Lancer l'app

```sh
cargo build -p zeron --bin helm-ade-engine     # le moteur, depuis la racine du dépôt
cd apps/zgx
mkdir -p /tmp/helm-essai /tmp/helm-essai-home
HELM_ADE_ZGX_ENGINE_PORT=27881 \
HELM_ADE_ZGX_ENGINE_DATA=/tmp/helm-essai HELM_ADE_ZGX_ENGINE_HOME=/tmp/helm-essai-home \
HELM_ADE_ZGX_MOCK=1 cargo run -- main          # la fenêtre principale
```

- Les trois variables `ENGINE` donnent à l'app ses propres données, à part de ton vrai Helm.
- `HELM_ADE_ZGX_MOCK=1` ajoute un faux agent (« Mock 1 ») : on teste sans rien envoyer au vrai Claude. Vérifie que c'est lui qui est choisi avant d'envoyer.
- Une modification dans `apps/zgx/ui` se voit tout de suite, sans recompiler.

### Faire le paquet Linux

Depuis la racine du dépôt :

```sh
V="$(grep -m1 '^version' Cargo.toml | sed 's/.*"\(.*\)".*/\1/')-dev.1"
export ZGX_VERSION=$V HELM_ADE_ENGINE_VERSION=$V LUAU_CXXFLAGS=-DNDEBUG
cargo build --release --locked -p zeron --bin helm-ade-engine
ZGX_ENGINE="$PWD/target/release/helm-ade-engine" scripts/package-linux.sh
ls target/package/                             # le .tar.gz est là
```

Pour l'essayer sans toucher à un Helm déjà installé, décompresse-le et lance :

```sh
HELM_ADE_DATA_DIR="$HOME/.helm-coppice-essai" HELM_ADE_IPC_PORT=27881 ./helm-ade
```

## Vérifier son travail

```sh
scripts/ci/build-zgx-cli.sh                    # une seule fois : l'outil des tests d'interface
scripts/ci/test-zgx.sh ui ~/zgx-cli/bin/zgx    # tests de l'interface
scripts/ci/test-zgx.sh rust                    # tests Rust de l'app
apps/zgx/tools/theme_shots.sh coppice          # une image de chaque page, dans apps/zgx/target/theme-shots
apps/zgx/tools/theme_shots.sh coppice home     # une seule page
```

`WAIT=800` devant la dernière commande change le moment de l'image, en millisecondes : c'est ainsi qu'on compare une animation, étape par étape. Les pages viennent de `apps/zgx/ui/theme_fixture.luau`, qui contient les mêmes tâches et les mêmes mots que la maquette.

### État des tests

- **Tests Rust de l'app :** tous passent (lancés en deux fois, avec quatre corrections entre les deux).
- **Tests de l'interface :** 1 447 passés, 0 échec.
- **Tests du moteur** (`cargo test --workspace`, à la racine) : pas relancés depuis le passage au mot « Lead ». Trois échouaient déjà avant ce travail : `repository_identity_spans_worktrees_and_clones`, `cursor_login_flow_spawns_shim_and_auto_activates`, `stop_cancels_sends_held_for_the_stopped_turn`. Onze autres échouaient seulement à cause de la machine de travail (compte administrateur, réglages git).
- **GitHub** relance ses propres vérifications à chaque push : le résultat est en bas de la pull request.

## Où sont les choses

Tout est dans `apps/zgx/ui`, sauf indication contraire.

| Quoi | Où |
|---|---|
| Les dessins de chaque thème | `ds/theme_art/coppice.luau`, `pharos.luau`, `aloft.luau` |
| Ce que les dessins partagent | `ds/theme_art/parts.luau`, `init.luau` |
| Les couleurs | `crates/theme/src/builtins.rs` (racine), `ds/palettes.luau` |
| La liste et l'ordre des thèmes | `apps/zgx/src/themes.rs`, `palettes.DRAWN` |
| Accueil, conversation, Lead | `screens/chat/` (`home`, `composer`, `lead`, `nemo`, `at_work`) |
| Colonne de gauche, recherche, terminal | `screens/shell/` |
| Boîte de message, demandes d'accord | `ds/composer.luau`, `ds/composer_ask.luau` |
| Étapes du travail, la branche | `ds/activity.luau`, `ds/step_kinds.luau`, `ds/transcript.luau` |
| Panneau des changements | `screens/panel/`, `apps/zgx/plugins-builtin/git` |
| Bots, réglages | `screens/bots/`, `screens/settings/` |

À lire aussi : `apps/zgx/docs/themes.md`.

### Les pièges déjà rencontrés

- Après un changement de l'interface par défaut : dans `apps/zgx`, `HELM_ADE_V2_BLESS=1 cargo test --bin zeron-zgx zeron_v2_is_in_step`.
- Une icône : ajouter le svg dans `ui/assets/icons/ui`, son nom dans `ds/icon.luau`, puis `python3 tools/icon_svgs.py`.
- Un texte : il doit exister en anglais, français et chinois (`python3 tools/i18n.py`, voir `docs/i18n.md`).
- Les plugins ne voient pas le thème porté : ils lisent `zeron.drawn` avec `git.drawn()`.
- `from` est un mot réservé dans les shaders. `ui.use_state` marche seulement dans un `ui.component`. Un état ne peut pas contenir de fonction.
- `$space.5` vaut 24 et `$space.6` vaut 32. Pour les 20 de la maquette : `ui.raw(20, …)`.
- Les tests d'interface mesurent les textes avec une autre police : comparer les largeurs sur les captures.
- `ds/steps.luau` appartient à l'accueil du premier lancement ; les étapes du travail sont dans `ds/step_kinds.luau`.

## Les règles à garder

- Le résultat doit être comme les maquettes : couleurs, tailles, animations. Ne jamais modifier les maquettes.
- Sombre, des touches de couleur, des points et de l'ASCII, mais une app classique, simple et soignée.
- Interface d'abord en anglais. « Lead » est l'orchestrateur. Ne pas renommer l'app.
- On peut changer l'interface et le back-end. Demander avant de retirer une fonction ou de toucher aux données enregistrées.
- Ne pas passer au thème suivant sans validation.

## Ce qui n'est pas dans GitHub

- Les maquettes : elles sont dans ton compte Claude.
- Les images de comparaison et les petits scripts de capture des maquettes, qui vivaient sur la machine de travail. `theme_shots.sh` remplace la partie qui concerne l'app.
- Tes données Helm (conversations, réglages, connexions) : elles restent sur l'ancien PC, dans `~/.helm-ade` ou `~/.helm-coppice-essai`.

## Dire à Claude pour reprendre

> Lis `docs/plans/coppice-themes-reprise.md` sur la branche `claude/coppice-themes` et continue. Fais d'abord le paquet Linux de Coppice pour que je le teste. Voici les liens des maquettes : …

## Le plan détaillé de Pharos

Pour la personne ou l'agent qui code. Mesures en pixels, à revérifier sur la maquette.

**Le dessin**
- Faire de la côte (`COAST`) un shader de couche, avec les lettres dessinées dans un atlas (vraie Geist Mono), les étoiles et le rocher dans la couche.
- Garder vides les zones autour du bonjour, de la boîte et des suggestions (rectangles agrandis de 8 × 4).
- Corriger le signe de l'ombre de la tour : `-u*.45*(ux<0?1:-1)*.7`.

**La lumière et les bateaux**
- La lumière tourne à environ 0,72 rad/s, plus vite à l'envoi, avec un lissage d'environ 0,37 s.
- Pendant qu'on écrit : pas de bateaux, la lumière se tourne vers la boîte (angle 2,75 pendant 2,4 s).
- À l'envoi, les bateaux partent : « On it. I'm keeping watch. »

**Les pages** (`x`, `y` : place du phare ; `top` : haut du ciel ; `c` : taille d'une case)

| Page | Dessin |
|---|---|
| Accueil | la boîte 7 px plus bas |
| Lead | 218 de haut, x .09 y .5 top .06 c 7, puis la ligne des noms (marges 6/10, à 20 % de la gauche) |
| Demande d'accord et boîte | `port`, 210 × 92, x .84 y .66 top .14 c 4.6, trois états : demande, répondu, parti |
| Tâche | `trip`, 112 de haut, x .94 y .62 top .04 c 5.5 |
| Appel | x .5 y .56 top .1, avec les anneaux ; voix 320 × 30 |
| Nouveau bot | `solo`, 200 de haut, x .5 y .7 top .1 c 5, plus `sched` |
| Bot | `day` |
| Aperçu des réglages | x .78 y .62 top .1 c 3.6 |

**À reprendre de Coppice, pour Pharos et Aloft**
- Les réglages de `tokens` : `backdrop`, l'ombre de la boîte, les fonds de ton (`#50be781c`, `#eb645a1f`), l'arrondi 12 des bulles, le code dans le texte en 12, `code_wash`.
- `Ask()` doit réagir à la réponse (`answer`), comme la fleur de Coppice qui s'ouvre ou se ferme. Pour l'instant Pharos et Aloft l'ignorent.
