# Exercice 3, pull request en binôme

Cet exercice se fait sur un nouveau clone de ce dépôt, car votre clone du matin contient vos commits des exercices 1 et 2. Vous avez 60 minutes. Chacun ouvre une pull request, et son binôme la relit.

> [!NOTE]
> La branche `main` de ce dépôt est protégée. Personne ne peut y pousser directement. Chaque modification passe par une pull request approuvée par un collègue. Pour pousser votre branche, il faut avoir accepté l'invitation à collaborer reçue par email.

## Les tâches

Le formateur attribue une tâche à chaque participant. Chaque tâche touche un fichier différent.

| Tâche | Fichier | Modification |
| --- | --- | --- |
| A | `schema/tables/clients.sql` | Ajouter la colonne `telephone VARCHAR2(20)` après `email`. |
| B | `schema/tables/factures.sql` | Ajouter la colonne `date_echeance DATE` après `date_facture`. |
| C | `schema/tables/lignes_facture.sql` | Refuser les quantités nulles ou négatives en ajoutant `CHECK (quantite > 0)` à la définition de `quantite`. |
| D | `README.md` | Ajouter sous « Règle de l'équipe » la phrase « Chaque évolution passe par une branche et une pull request. » |

## Étapes

| Étape | Ce que vous faites | Commande Git |
| --- | --- | --- |
| 1 | Clonez à nouveau ce dépôt dans VS Code, dans un autre dossier que celui du matin. | `git clone <url> <dossier>` |
| 2 | Créez une branche à votre prénom et à votre tâche, par exemple `alice/telephone-client`. | `git branch alice/telephone-client` puis `git checkout alice/telephone-client` |
| 3 | Faites la modification de votre tâche et enregistrez un commit dont le message dit ce qu'il fait. | `git add` puis `git commit` |
| 4 | Publiez votre branche sur GitHub avec le bouton **Publish Branch** de VS Code. | `git push -u origin <branche>` |
| 5 | Sur GitHub, ouvrez une pull request de votre branche vers `main`. Le titre dit ce que fait la modification, la description dit pourquoi. Désignez votre binôme comme relecteur dans **Reviewers**. | |
| 6 | Relisez la pull request de votre binôme dans l'onglet **Files changed**. Laissez au moins un commentaire sur une ligne, une question ou une suggestion. Terminez la relecture avec **Request changes** ou **Comment**. | |
| 7 | Répondez au commentaire reçu. Si une correction est demandée, faites-la dans VS Code sur la même branche, puis poussez. La pull request se met à jour toute seule. Marquez ensuite la conversation comme résolue. | `git commit` puis `git push` |
| 8 | Quand la pull request de votre binôme vous convient, approuvez-la avec **Approve**. | |
| 9 | Une fois votre pull request approuvée, fusionnez-la avec **Merge pull request**, puis supprimez la branche avec **Delete branch**. | |
| 10 | Dans VS Code, revenez sur `main` et récupérez le travail des autres. | `git checkout main` puis `git pull` |

## Ce que vous devez voir à la fin

- [ ] Les quatre pull requests apparaissent comme fusionnées dans l'onglet **Pull requests** de GitHub, filtre **Closed**.
- [ ] Chaque pull request montre un commentaire, sa réponse et une approbation.
- [ ] Votre `main` local contient les quatre modifications.

[Retour à la liste des exercices](../README.md)
