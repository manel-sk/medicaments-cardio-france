# Médicaments cardiovasculaires remboursés en France (2025)

## Question
Qui consomme ces médicaments, dans quelles régions, lesquels et à quel coût ?

## Données et outils
Open Medic 2025 (Assurance Maladie), R (readr, dplyr, ggplot2)

## Résultats
- La grande majorité des boîtes concerne les 60 ans et plus.
![Âge et sexe](age_sexe.png)


- La part du cardiovasculaire va d'environ 9 % à 12 % selon les régions.
![Régions](regions.png)

- Système rénine-angiotensine, cholestérol et bêtabloquants : environ 70 % des boîtes.
![Types](types.png)

- Le cholestérol est 2e en boîtes mais 1er en montant remboursé.
![Coût](cout.png)

## Limites
Pharmacie de ville uniquement, boîtes et non patients,
durées de traitement différentes, pas de correction par l'âge.
