# Exercice 2, branches et conflit

Vous continuez dans votre clone de l'exercice 1. Vous avez 45 minutes, en binôme. La première partie se déroule sans accroc. La seconde provoque un conflit, préparé exprès.

> [!NOTE]
> Une branche est une ligne de travail séparée. Ce que vous faites dessus ne touche pas `main` tant que vous ne la fusionnez pas.

## Partie 1, votre évolution sur une branche

| Étape | Ce que vous faites | Commande Git |
| --- | --- | --- |
| 1 | Créez la branche `evolution/nb-lignes` à partir de `main`, puis placez-vous dessus. | `git branch evolution/nb-lignes` puis `git checkout evolution/nb-lignes` |
| 2 | Ajoutez la fonction `nb_lignes` dans `packages/pkg_factures.pks` et dans `packages/pkg_factures.pkb`. Le code est donné plus bas. Enregistrez un commit avec le message `pkg_factures : ajout de la fonction nb_lignes`. | `git add` puis `git commit` |
| 3 | Revenez sur `main` et ouvrez `pkg_factures.pkb`. La fonction `nb_lignes` n'y est pas. | `git checkout main` |
| 4 | Fusionnez `evolution/nb-lignes` dans `main`. La fonction apparaît. | `git merge evolution/nb-lignes` |
| 5 | Supprimez la branche `evolution/nb-lignes`, dont vous n'avez plus besoin. | `git branch -d evolution/nb-lignes` |

## Partie 2, le conflit

Bruno a développé la fonction `email_existe` sur sa branche `evolution/email-existe`. Il l'a ajoutée à la fin de `pkg_clients`, au même endroit que `nb_factures` et que votre `compter_clients`.

| Étape | Ce que vous faites | Commande Git |
| --- | --- | --- |
| 6 | Récupérez les branches publiées sur GitHub, puis trouvez celle de Bruno dans le graphe. Pour la voir, choisissez **All** dans le filtre des branches, en haut du graphe. Regardez de quel commit elle part. | `git fetch` |
| 7 | Fusionnez `origin/evolution/email-existe` dans `main`. Git s'arrête et signale un conflit dans `pkg_clients.pks` et dans `pkg_clients.pkb`. | `git merge origin/evolution/email-existe` |
| 8 | Ouvrez `pkg_clients.pks`, listé dans **Merge Changes**, puis cliquez sur **Resolve in Merge Editor**. Gardez les lignes des deux côtés, relisez le résultat, puis cliquez sur **Complete Merge**. Faites de même pour `pkg_clients.pkb`. | modifier le fichier, puis `git add <fichier>` |
| 9 | Terminez la fusion par un commit. VS Code propose déjà un message. | `git commit` |

> [!IMPORTANT]
> Git ne sait pas quelles lignes garder, c'est à vous de décider. Ici, il faut garder les fonctions de `main` et celle de Bruno. Relisez le résultat avant de terminer la fusion.

## Le code à ajouter

Dans `packages/pkg_factures.pks`, juste avant `END pkg_factures;` :

```sql
  FUNCTION nb_lignes (p_id_facture IN NUMBER) RETURN NUMBER;
```

Dans `packages/pkg_factures.pkb`, juste avant `END pkg_factures;` :

```sql
  FUNCTION nb_lignes (p_id_facture IN NUMBER) RETURN NUMBER IS
    v_nb NUMBER;
  BEGIN
    SELECT COUNT(*) INTO v_nb FROM lignes_facture WHERE id_facture = p_id_facture;
    RETURN v_nb;
  END nb_lignes;
```

## Ce que vous devez voir à la fin

- [ ] `pkg_factures.pkb` contient la fonction `nb_lignes`.
- [ ] `pkg_clients.pks` et `pkg_clients.pkb` contiennent `nb_factures`, `compter_clients` et `email_existe`.
- [ ] Aucun fichier ne contient de ligne `<<<<<<<`, `=======` ou `>>>>>>>`.
- [ ] Dans le graphe, la branche de Bruno rejoint `main` par un commit de fusion.

[Retour à la liste des exercices](../README.md)
