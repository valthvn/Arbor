# Idées à implémenter plus tard (Arbor)

Ce document recense les évolutions produit et d'interface à reprendre ultérieurement, hors du chantier immédiat des thèmes Coppice / Aloft.

---

## 1. Quotas de modèles en bas à gauche de la barre latérale

- **Objectif** : Réintroduire un affichage propre et soigné des quotas restants par agent/compte en bas à gauche de la barre latérale.
- **Notes** :
  - L'ancien code des quotas en bas à gauche (`apps/zgx/ui/screens/shell/quotas.luau` et le bloc `#nav-left` dans `nav.luau`) a été entièrement supprimé pour repartir sur une base saine plus tard.
  - À concevoir ultérieurement avec un vrai design dédié (multi-providers, jauge lisible, interaction directe vers *Abonnements*, sans encombrer la barre latérale).

---

## 2. Refonte Solo vs Lead (inspiration Katana de Maxblade) — *Implémentée*

- **Fait** :
  - **Nouvelle tâche = toujours Solo** : le sélecteur `Lead / Solo` (`#chat-who`) et la prévisualisation de découpage dans le compositeur ont été supprimés.
  - **Lead = grand orchestrateur permanent de l'IDE** :
    - Toujours accessible et appelable en 1 clic depuis la barre latérale (`#nav-lead`, `#nav-lead-call`, `#nav-lead-mute`, `#nav-lead-hang-up`) et la barre de titre quand la barre latérale est repliée.
    - Outils complets d'orchestration ADE exposés à Lead (`list_models`, `configure_task` multi-providers/modèles/efforts, `launch_team` leader+workers, `create_project`, `create_directory`, `create_group`, `rename_task`, `set_lead_brain`, `show(what="task")`).
