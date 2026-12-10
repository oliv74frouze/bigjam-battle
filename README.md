# Battle musicale : mode d'emploi

En ligne : **https://oliv74frouze.github.io/bigjam-battle/**

| Vue | Adresse | Pour qui |
|---|---|---|
| Public | https://oliv74frouze.github.io/bigjam-battle/ | Les spectateurs, via le QR code (téléphone) |
| Écran de scène | https://oliv74frouze.github.io/bigjam-battle/#ecran | Le vidéoprojecteur : votes en direct, minuteur, QR code, chaussettes qui volent |
| Régie | https://oliv74frouze.github.io/bigjam-battle/#regie | L'organisateur ou l'arbitre (code par défaut : 1234, à changer) |

Le QR code est affiché dans la régie et sur l'écran de scène.

## Où sont les données

- Code : dépôt GitHub `oliv74frouze/bigjam-battle` (GitHub Pages).
- Votes et réglages : projet Supabase **tablee**, dans une seule table `bigjam_battle`. Elle ne touche pas aux autres tables. Le script d'installation est `supabase.sql`.
- Le public ne peut écrire qu'au travers d'une fonction qui n'accepte que les chemins du battle (votes, chaussettes, propositions, réglages).
- Avec l'offre gratuite, Supabase met le projet en pause après 7 jours sans aucune visite. Les données sont gardées : bouton « Resume project » dans Supabase. Pensez à ouvrir la page quelques jours avant le concert.

## Déroulé d'une manche (depuis la régie)

1. **Lancer la manche** : l'appli tire au sort 3 morceaux (hors morceaux déjà joués) et 4 styles. Sur les téléphones, chacun choisit un morceau puis le style dans lequel il veut l'entendre : chaque vote est un couple morceau + style.
2. **Clore les votes et tirer la condition** : le morceau le plus demandé l'emporte, avec le style préféré de ceux qui l'ont choisi ; l'appli tire au sort une condition spéciale et un temps de préparation, et lance le minuteur sur l'écran de scène.
3. **Lancer la prestation**, puis **Ouvrir le vote du public** : chacun lève son « panneau » de la couleur de son équipe préférée sur son téléphone.
4. **Afficher le résultat**, puis **Terminer la manche**.

Pendant le vote, la régie voit les chiffres, le public et l'écran seulement le nombre de votants. Jamais de score cumulé ni de classement ; on peut aussi masquer le détail des votes dans les paramètres. « Lancer ma chaussette » marche tout le temps (une toutes les 15 secondes par téléphone).

## Bon à savoir

- Suggestions de titres : en tapant dans « Proposer un morceau » (public) ou « Ajouter un morceau » (régie), l'appli propose des titres du catalogue Deezer (repli iTunes, puis liste intégrée d'environ 300 classiques).
- Un vote par téléphone et par étape, modifiable tant que le vote est ouvert. Contournable en navigation privée : suffisant pour une soirée amicale.
- Le code de la régie évite les clics accidentels, ce n'est pas une vraie sécurité.
- « Remettre la soirée à zéro » efface votes, chaussettes et propositions, garde les paramètres.
- Prévoir du réseau dans la salle (4G ou Wi‑Fi invité).
