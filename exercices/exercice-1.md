# Exercice 1, Git sur son poste

Vous travaillez sur ce dépôt, l'application de facturation de l'équipe. Vous avez 45 minutes, en binôme, et chacun travaille dans son propre clone.

> [!NOTE]
> Chaque étape se fait dans VS Code. La dernière colonne donne la commande Git qui fait la même chose. Vous la retrouverez sur l'aide-mémoire.

## Étapes

| Étape | Ce que vous faites | Commande Git |
| --- | --- | --- |
| 1 | Clonez ce dépôt dans VS Code. Son URL se copie depuis le bouton **Code**, sur la page d'accueil du dépôt. | `git clone <url>` |
| 2 | Dans la section **Graph**, trouvez qui a ajouté la vérification des emails, et quel jour. Le survol d'un commit affiche sa date. | `git log` |
| 3 | Ouvrez ce commit et lisez les lignes ajoutées dans `pkg_clients.pkb`. | `git show <commit>` |
| 4 | Ajoutez la fonction `compter_clients` dans `packages/pkg_clients.pks` et dans `packages/pkg_clients.pkb`. Le code est donné plus bas. | |
| 5 | Regardez la différence entre vos fichiers et la dernière version enregistrée. | `git diff` |
| 6 | Enregistrez un commit avec ces deux fichiers. Le message dit ce que fait la modification, par exemple `pkg_clients : ajout de la fonction compter_clients`. | `git add` puis `git commit` |
| 7 | Remettez `pkg_clients.pkb` tel qu'il était à sa création, sans toucher à l'historique. Copiez l'identifiant du commit de création avec **Copy Commit Hash**, dans **Timeline**, puis lancez la commande dans le terminal. Lisez le fichier, puis revenez à votre version avec **Discard Changes**. | `git restore --source=<commit> <fichier>` puis `git restore <fichier>` |
| 8 | Vérifiez que votre commit apparaît en haut de la branche `main`. | `git log --oneline` |

## Le code à ajouter

Dans `packages/pkg_clients.pks`, juste avant `END pkg_clients;` :

```sql
  FUNCTION compter_clients RETURN NUMBER;
```

Dans `packages/pkg_clients.pkb`, juste avant `END pkg_clients;` :

```sql
  FUNCTION compter_clients RETURN NUMBER IS
    v_nb NUMBER;
  BEGIN
    SELECT COUNT(*) INTO v_nb FROM clients;
    RETURN v_nb;
  END compter_clients;
```

## Ce que vous devez voir à la fin

- [ ] Votre commit est en haut de la branche `main`, juste au-dessus de « pkg_clients : ajout de la fonction nb_factures ».
- [ ] La liste **Changes** de VS Code est vide.

[Retour à la liste des exercices](../README.md)
