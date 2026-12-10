CREATE OR REPLACE PACKAGE pkg_factures AS
  FUNCTION total_ttc (p_id_facture IN NUMBER) RETURN NUMBER;
END pkg_factures;
/
