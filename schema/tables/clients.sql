CREATE TABLE clients (
  id_client     NUMBER        GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nom           VARCHAR2(100) NOT NULL,
  email         VARCHAR2(200),
  taux_remise   NUMBER(4,2)   DEFAULT 0 NOT NULL,
  date_creation DATE          DEFAULT SYSDATE NOT NULL
);
