CREATE OR REPLACE PACKAGE BODY pkg_factures AS

  c_taux_tva CONSTANT NUMBER := 20; -- en pourcentage

  FUNCTION total_ht (p_id_facture IN NUMBER) RETURN NUMBER IS
    v_total NUMBER;
  BEGIN
    SELECT NVL(SUM(quantite * prix_unitaire), 0)
      INTO v_total
      FROM lignes_facture
     WHERE id_facture = p_id_facture;
    RETURN v_total;
  END total_ht;

  FUNCTION total_ttc (p_id_facture IN NUMBER) RETURN NUMBER IS
    v_remise clients.taux_remise%TYPE;
  BEGIN
    SELECT c.taux_remise
      INTO v_remise
      FROM factures f
      JOIN clients c ON c.id_client = f.id_client
     WHERE f.id_facture = p_id_facture;
    RETURN ROUND(total_ht(p_id_facture) * (1 - v_remise / 100) * (1 + c_taux_tva / 10), 2);
  END total_ttc;

END pkg_factures;
/
