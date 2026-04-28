-- 1?? Activer AUTOTRACE pour voir résultats + plan + stats
SET AUTOTRACE ON

-- 2?? Exécuter ta requête
SELECT *  from  table 
;

-- 3?? Vérifier le plan théorique
EXPLAIN PLAN FOR
SELECT *  from  table ';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);

-- 4?? Vérifier le plan réel après exécution
SELECT * 
FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(NULL, NULL, 'ALLSTATS LAST'));

-- 5?? (Optionnel) Activer le trace SQL pour analyse détaillée
ALTER SESSION SET sql_trace = TRUE;

-- Exécuter ta requête ici

ALTER SESSION SET sql_trace = FALSE;
-- Le fichier trace généré peut être analysé avec TKPROF
