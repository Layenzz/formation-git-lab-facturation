CREATE TABLE factures (
  id_facture   NUMBER       GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  id_client    NUMBER       NOT NULL REFERENCES clients (id_client),
  date_facture DATE         DEFAULT SYSDATE NOT NULL,
  statut       VARCHAR2(20) DEFAULT 'BROUILLON' NOT NULL
);
