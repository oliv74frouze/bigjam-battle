# Battle musicale : mode d'emploi

En ligne : **https://oliv74frouze.github.io/bigjam-battle/**

Deux liens seulement :

| Vue | Adresse | Pour qui |
|---|---|---|
| Public | https://oliv74frouze.github.io/bigjam-battle/ | Les spectateurs, via le QR code (téléphone) |
| Écran de scène | https://oliv74frouze.github.io/bigjam-battle/#ecran | Le vidéoprojecteur. C'est lui qui pilote la soirée : ouvrez-le sur un seul écran. |

## Déroulé d'une manche

1. Sur l'écran de scène, cliquez **Lancer la manche**. Pour **chaque groupe**, 3 morceaux et 3 styles sont tirés au sort, tous différents d'un groupe à l'autre. Un morceau déjà proposé ne revient pas de la soirée (environ 300 morceaux, soit une cinquantaine de manches).
2. **Vote (2 min)** : sur son téléphone (une moitié par groupe, à ses couleurs), chacun choisit un morceau et un style pour chaque groupe. Les votes s'affichent en direct sur l'écran, les deux groupes côte à côte.
3. À zéro, chaque groupe reçoit son morceau et son style, avec une condition spéciale commune tirée au sort. **Préparation (5 min)** avec minuteur.
4. À zéro, **live** : les deux groupes jouent l'un après l'autre. Pas de vote pendant ce temps.
5. Après les deux prestations, cliquez **Fin des prestations : ouvrir le vote**. Le public a **1 minute** pour toucher son équipe préférée sur son téléphone ; la **jauge** bouge en direct sur l'écran.
6. **Résultat** : l'équipe qui a la jauge de son côté gagne 1 point (rien en cas d'égalité). Le **score de la soirée** s'affiche au résultat et à côté des noms des équipes. Puis **Lancer la manche suivante**.

C'est la jauge finale qui désigne la prestation préférée du public. Les petits boutons « Clore le vote maintenant » / « Commencer le live maintenant » permettent d'abréger un minuteur. « Lancer ma chaussette » marche tout le temps (une toutes les 15 secondes par téléphone).

## Réglages (bouton sur l'écran de scène)

Noms et couleurs des équipes, durées (vote, préparation, minute de vote après les prestations), affichage du détail des votes, listes de morceaux, styles et conditions spéciales, et remise à zéro de la soirée (manches, votes, chaussettes et score).

## Où sont les données

- Code : dépôt GitHub `oliv74frouze/bigjam-battle` (GitHub Pages).
- Votes et réglages : projet Supabase **tablee**, table `bigjam_battle` (script `supabase.sql`). Les autres tables ne sont pas touchées.
- Avec l'offre gratuite, Supabase met le projet en pause après 7 jours sans visite (données gardées, bouton « Resume project »). Ouvrez la page quelques jours avant le concert.
- Un vote par téléphone, modifiable jusqu'à la fin du vote. Contournable en navigation privée : suffisant pour une soirée amicale.
- Prévoir du réseau dans la salle (4G ou Wi‑Fi invité).
