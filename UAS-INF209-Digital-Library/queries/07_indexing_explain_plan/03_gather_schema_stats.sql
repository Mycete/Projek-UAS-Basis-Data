-- ============================================================================
-- D07 [OPT-03]: Pembaruan Statistik Optimizer (DBMS_STATS)
-- ============================================================================
BEGIN
    DBMS_STATS.GATHER_SCHEMA_STATS(ownname => USER);
END;
/
