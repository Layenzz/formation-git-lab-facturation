CREATE OR REPLACE PACKAGE BODY pkg_factures AS

  c_taux_tva CONSTANT NUMBER := 0.20;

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
  BEGIN
    RETURN ROUND(total_ht(p_id_facture) * (1 + c_taux_tva), 2);
  END total_ttc;

END pkg_factures;
/
