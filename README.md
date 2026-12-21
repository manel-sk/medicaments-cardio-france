# Médicaments cardiovasculaires remboursés en France (2025)

## Question
Qui consomme ces médicaments, dans quelles régions, lesquels et à quel coût ?

## Données et outils
Open Medic 2025 (Assurance Maladie), R (readr, dplyr, ggplot2)

## Résultats
- La grande majorité des boîtes concerne les 60 ans et plus.
![Âge et sexe](age_sexe.png)


Avant 60 ans, les hommes ont plus de boîtes que les femmes. Après 60 ans, les femmes passent légèrement devant, ce qui peut s'expliquer par leur plus grand nombre à ces âges.


- La part du cardiovasculaire va d'environ 9 % à 12 % selon les régions.
![Régions](region.png)


L'Outre-mer a la part la plus élevée et l'Île-de-France la plus faible, peut-être à cause d'une population plus jeune (hypothèse non vérifiée).

- Système rénine-angiotensine, cholestérol et bêtabloquants : environ 70 % des boîtes.
![Types](types.png)


Les médicaments agissant sur la tension et le cœur arrivent en tête, devant ceux contre le cholestérol.

- Le cholestérol est 2e en boîtes mais 1er en montant remboursé.
![Coût](cout.png)

Le cholestérol coûte le plus : environ 15 € remboursés par boîte, contre 5 € pour les bêtabloquants.

## Limites
Pharmacie de ville uniquement, boîtes et non patients,
durées de traitement différentes, pas de correction par l'âge.

## Pour aller plus loin
Comparer plusieurs années et tenir compte de l'âge de la population de chaque région.
