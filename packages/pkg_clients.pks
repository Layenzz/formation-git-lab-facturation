CREATE OR REPLACE PACKAGE pkg_clients AS
  FUNCTION creer_client (p_nom IN VARCHAR2, p_email IN VARCHAR2) RETURN NUMBER;
  FUNCTION trouver_client (p_email IN VARCHAR2) RETURN NUMBER;
  FUNCTION nb_factures (p_id_client IN NUMBER) RETURN NUMBER;
END pkg_clients;
/
