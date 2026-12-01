# Base de données SQL : contrats d'assurance habitation

Création d'une base de données relationnelle à partir de deux fichiers CSV, puis 12 requêtes SQL pour répondre aux questions d'un assureur.

**Outils :** SQL · SQLite · SQLiteStudio · modélisation relationnelle
**Contexte :** projet du parcours Data Analyst d'OpenClassrooms (juillet 2026).

---

## La démarche

1. **Explorer les données** : 2 fichiers, `Contrat` (30 335 contrats) et `Region` (38 916 communes). J'ai choisi le type et la taille de chaque colonne d'après les valeurs observées. Par exemple, les codes de département sont en `VARCHAR` à cause de la Corse (2A, 2B).
2. **Dictionnaire des données** : nom, type, taille, clé et description de chaque colonne (`dictionnaire-des-donnees.xlsx`).
3. **Schéma relationnel** : 2 tables reliées par une clé étrangère. Une commune peut avoir plusieurs contrats.
4. **Création de la base** dans SQLite (`creation_tables.sql`), chargement des données, puis contrôle du nombre de lignes.
5. **12 requêtes** pour répondre aux questions métier (`requetes.sql`).

![Schéma relationnel](images/schema-relationnel.jpg)

## Les requêtes

Du plus simple au plus complet :

| # | Question | Notions SQL |
|---|---|---|
| 1 | Contrats et surfaces pour le code postal 92100 | `SELECT`, `WHERE` |
| 2 | Liste des régions | `DISTINCT` |
| 3 | Nombre de contrats sur des résidences principales | `COUNT` |
| 4 | Les 5 plus grandes surfaces | `ORDER BY`, `LIMIT` |
| 5 | Cotisation mensuelle moyenne | `AVG`, `ROUND` |
| 6 | Contrats par tranche de valeur déclarée | `GROUP BY` |
| 7 | Formules « Integral » en Pays de la Loire | `JOIN` |
| 8 | Maisons du département 71 | `JOIN` + plusieurs conditions |
| 9 | Surface moyenne à Paris | `JOIN` + `AVG` |
| 10 | Top 10 des départements par cotisation moyenne | `JOIN`, `GROUP BY`, `ORDER BY` |
| 11 | Communes avec au moins 150 contrats | `HAVING` |
| 12 | Nombre de contrats par région | `JOIN`, `GROUP BY` |

Exemple, la requête 11 :

```sql
SELECT Region.com_nom_maj_court, COUNT(*) AS nb_contrats
FROM Contrat
JOIN Region ON Contrat.Code_dep_code_commune = Region.Code_dep_code_commune
GROUP BY Region.com_nom_maj_court
HAVING COUNT(*) >= 150
ORDER BY nb_contrats DESC;
```

## Contenu du dépôt

| Fichier | Description |
|---|---|
| `creation_tables.sql` | Création des 2 tables (types, `NOT NULL`, clés primaires et étrangère) |
| `requetes.sql` | Les 12 requêtes |
| `assurance.db` | La base SQLite complète, prête à interroger |
| `dictionnaire-des-donnees.xlsx` | Le dictionnaire des données |
| `donnees/` | Les 2 fichiers CSV d'origine |
| `images/` | Le schéma relationnel et le contrôle du chargement |
| `livrables/` | Les livrables en PDF : document technique, résultats des requêtes, méthodologie, grille |

## Essayer

Ouvrir `assurance.db` dans [SQLiteStudio](https://sqlitestudio.pl/) ou [DB Browser for SQLite](https://sqlitebrowser.org/), puis lancer les requêtes de `requetes.sql`.
