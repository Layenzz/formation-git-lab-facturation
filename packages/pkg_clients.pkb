CREATE OR REPLACE PACKAGE BODY pkg_clients AS

  FUNCTION creer_client (p_nom IN VARCHAR2, p_email IN VARCHAR2) RETURN NUMBER IS
    v_id clients.id_client%TYPE;
  BEGIN
    IF p_email IS NOT NULL AND NOT REGEXP_LIKE(p_email, '^[^@]+@[^@]+\.[^@]+$') THEN
      RAISE_APPLICATION_ERROR(-20001, 'Email invalide : ' || p_email);
    END IF;
    INSERT INTO clients (nom, email)
    VALUES (p_nom, LOWER(p_email))
    RETURNING id_client INTO v_id;
    RETURN v_id;
  END creer_client;

  FUNCTION trouver_client (p_email IN VARCHAR2) RETURN NUMBER IS
    v_id clients.id_client%TYPE;
  BEGIN
    SELECT id_client INTO v_id
      FROM clients
     WHERE email = LOWER(p_email);
    RETURN v_id;
  EXCEPTION
    WHEN NO_DATA_FOUND THEN
      RETURN NULL;
  END trouver_client;

  FUNCTION nb_factures (p_id_client IN NUMBER) RETURN NUMBER IS
    v_nb NUMBER;
  BEGIN
    SELECT COUNT(*) INTO v_nb
      FROM factures
     WHERE id_client = p_id_client;
    RETURN v_nb;
  END nb_factures;

END pkg_clients;
/
