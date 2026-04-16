-- Check brand column existence across all 20 tables
-- Run this on BigQuery console (data-dtp-prd-aa1a project)

-- ============================================
-- 1. STG dataset
-- ============================================
SELECT
  table_name,
  column_name,
  data_type,
  'data-dtp-prd-aa1a.stg' AS dataset
FROM `data-dtp-prd-aa1a.stg.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name IN (
  'stg_snapshot_organization_detail',
  'cashback',
  'mobi_master_hierarchy_feed',
  'mobo_indosat_voucher_tagging',
  'salmo_commission_incentive',
  'salmo_offline_usage_incentive',
  'sellin_sellout_stock_entry_success',
  'stock_balance_daily',
  'ifrs_prepaid_salmo',
  'mobii_physical_distribution',
  'mobo_sp_tag_outlet',
  'organization_kyc_detail',
  'koin_validity_detail',
  'fdv_mobo_injection',
  'tmp_mobo_pending',
  'tmp_mobo_reject'
)
AND lower(column_name) LIKE '%brand%'

UNION ALL

-- ============================================
-- 2. SMY dataset
-- ============================================
SELECT
  table_name,
  column_name,
  data_type,
  'data-dtp-prd-aa1a.smy' AS dataset
FROM `data-dtp-prd-aa1a.smy.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name IN (
  'cst_rechrg_dly_smy'
)
AND lower(column_name) LIKE '%brand%'

UNION ALL

-- ============================================
-- 3. SOR dataset
-- ============================================
SELECT
  table_name,
  column_name,
  data_type,
  'data-dtp-prd-aa1a.sor' AS dataset
FROM `data-dtp-prd-aa1a.sor.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name IN (
  'mobo_revenue',
  'fdv_mobo_pm_join2'
)
AND lower(column_name) LIKE '%brand%'

UNION ALL

-- ============================================
-- 4. TWE dataset
-- ============================================
SELECT
  table_name,
  column_name,
  data_type,
  'data-dtp-prd-aa1a.twe' AS dataset
FROM `data-dtp-prd-aa1a.twe.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name IN (
  'mobo_sellout_tag_frontliner'
)
AND lower(column_name) LIKE '%brand%'

ORDER BY dataset, table_name, column_name;
