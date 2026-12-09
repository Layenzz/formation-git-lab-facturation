# Exercice 4, annuler une erreur

Vous revenez dans votre clone du matin, celui des exercices 1 et 2. Vous avez 30 minutes, en binôme. Chaque étape provoque une erreur courante, puis la corrige.

> [!IMPORTANT]
> Un commit qui n'existe que sur votre poste peut encore être corrigé. Un commit déjà poussé sur GitHub ne se corrige plus, parce que d'autres l'ont peut-être récupéré. On l'annule par un nouveau commit, avec un revert.

## Étapes

| Étape | Ce que vous faites | Commande Git |
| --- | --- | --- |
| 1 | Dans `packages/pkg_clients.pkb`, supprimez la fonction `trouver_client` et enregistrez le fichier. Abandonnez ensuite cette modification avec **Discard Changes**. | `git restore packages/pkg_clients.pkb` |
| 2 | Ajoutez la ligne `-- Calcul des montants des factures` en tête de `packages/pkg_factures.pks`. Enregistrez un commit avec le message `modif`. Ce message ne dit rien, alors corrigez-le en `pkg_factures : commentaire d'en-tête`. | `git commit --amend -m "<nouveau message>"` |
| 3 | Ajoutez la fonction `email_client` dans `packages/pkg_clients.pks` et dans `packages/pkg_clients.pkb`. Le code est donné plus bas. Enregistrez un commit avec seulement `pkg_clients.pkb` et le message `pkg_clients : ajout de la fonction email_client`. Ajoutez ensuite `pkg_clients.pks` à ce même commit, sans en créer un nouveau. | `git add packages/pkg_clients.pks` puis `git commit --amend --no-edit` |
| 4 | Le bogue de TVA vu ce matin vient du commit « pkg_factures : taux de TVA exprimé en pourcentage », qui est déjà sur GitHub. Annulez-le avec un revert. VS Code n'a pas de bouton pour ce geste. Dans le graphe, copiez l'identifiant du commit avec **Copy Commit Hash**, puis lancez la commande dans le terminal. | `git revert --no-edit <commit>` |

## Le code à ajouter

Dans `packages/pkg_clients.pks`, juste avant `END pkg_clients;` :

```sql
  FUNCTION email_client (p_id_client IN NUMBER) RETURN VARCHAR2;
```

Dans `packages/pkg_clients.pkb`, juste avant `END pkg_clients;` :

```sql
  FUNCTION email_client (p_id_client IN NUMBER) RETURN VARCHAR2 IS
    v_email clients.email%TYPE;
  BEGIN
    SELECT email INTO v_email FROM clients WHERE id_client = p_id_client;
    RETURN v_email;
  END email_client;
```

## Ce que vous devez voir à la fin

- [ ] `pkg_clients.pkb` contient toujours la fonction `trouver_client`.
- [ ] Le commit d'en-tête porte le message corrigé, et le message `modif` n'apparaît plus dans l'historique.
- [ ] Le commit « pkg_clients : ajout de la fonction email_client » contient les deux fichiers.
- [ ] Un commit « Revert … » est en haut de `main`. Dans `pkg_factures.pkb`, le taux vaut de nouveau `0.20` et `total_ttc` ne divise plus par 10.
- [ ] Le commit fautif est toujours dans l'historique.

[Retour à la liste des exercices](../README.md)
