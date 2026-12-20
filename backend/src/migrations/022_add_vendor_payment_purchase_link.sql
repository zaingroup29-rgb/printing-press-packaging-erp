-- ============================================================================
-- SUG-01: let a vendor payment be linked to the specific material purchase
-- it settles, mirroring the existing outsourced_transaction_id link (item 32)
-- - so a payment can show exactly which purchase/transaction it belongs to,
-- not just the partner it was paid to.
-- ============================================================================
ALTER TABLE vendor_payments ADD COLUMN material_purchase_id INTEGER REFERENCES material_purchases(id) ON DELETE SET NULL;

CREATE INDEX IF NOT EXISTS idx_vendor_payments_material_purchase ON vendor_payments(material_purchase_id);
