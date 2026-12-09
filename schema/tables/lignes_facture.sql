CREATE TABLE lignes_facture (
  id_ligne      NUMBER        GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  id_facture    NUMBER        NOT NULL REFERENCES factures (id_facture),
  libelle       VARCHAR2(200) NOT NULL,
  quantite      NUMBER(10,2)  NOT NULL,
  prix_unitaire NUMBER(10,2)  NOT NULL
);
