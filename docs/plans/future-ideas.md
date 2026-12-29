# Idées à implémenter plus tard (Arbor)

Ce document recense les évolutions produit et d'interface à reprendre ultérieurement, hors du chantier immédiat des thèmes Coppice / Aloft.

---

## 1. Quotas de modèles en bas à gauche de la barre latérale

- **Objectif** : Réintroduire un affichage propre et soigné des quotas restants par agent/compte en bas à gauche de la barre latérale.
- **Notes** :
  - L'ancien code des quotas en bas à gauche (`apps/zgx/ui/screens/shell/quotas.luau` et le bloc `#nav-left` dans `nav.luau`) a été entièrement supprimé pour repartir sur une base saine plus tard.
  - À concevoir ultérieurement avec un vrai design dédié (multi-providers, jauge lisible, interaction directe vers *Abonnements*, sans encombrer la barre latérale).

---

## 2. Refonte Solo vs Lead (inspiration Katana de Maxblade)

- **Constats actuels** :
  - Aujourd'hui, le compositeur de *Nouvelle tâche* propose un sélecteur `Lead / Solo`.
  - Dans la barre latérale, cliquer sur *Lead* ne fait rien (ou reste vide) si aucune tâche n'a été lancée en mode Lead au préalable.
- **Vision cible** :
  - **Nouvelle tâche = toujours Solo** : supprimer le choix `Lead / Solo` dans le compositeur ; créer une nouvelle tâche lance directement une tâche individuelle (Solo).
  - **Lead = grand orchestrateur permanent de l'IDE** (dans l'esprit de l'IDE **Katana** de Maxblade) :
    - Un orchestrateur central qui supervise l'ensemble de l'IDE et des tâches en cours.
    - Toujours accessible et actif dès qu'on clique sur **Lead** dans la barre latérale, même s'il n'y a aucune tâche Lead démarrée.
    - Possibilité d'interagir directement avec lui (chat, appel vocal / *call*, pilotage global, délégation et suivi de toutes les tâches).
