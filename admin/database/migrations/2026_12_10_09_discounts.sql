-- Discounts (%): set on catalog items (optional name and "valid until"), copied to invoice lines and to the
-- recurring services those lines start, so every later period keeps the discount. Invoices snapshot the total.

ALTER TABLE packages
  ADD COLUMN discount_pct DECIMAL(5,2) NOT NULL DEFAULT 0.00 COMMENT 'Catalog discount (%), 0 = none' AFTER price,
  ADD COLUMN discount_label VARCHAR(60) NOT NULL DEFAULT '' COMMENT 'Optional promo name printed on invoices' AFTER discount_pct,
  ADD COLUMN discount_until DATE NULL COMMENT 'Last day the discount applies to new invoices; NULL = no end' AFTER discount_label;

ALTER TABLE invoice_items
  ADD COLUMN discount_pct DECIMAL(5,2) NOT NULL DEFAULT 0.00 AFTER unit_price,
  ADD COLUMN discount_label VARCHAR(60) NOT NULL DEFAULT '' AFTER discount_pct,
  ADD COLUMN discount_amount DECIMAL(12,2) NOT NULL DEFAULT 0.00 COMMENT 'quantity x unit_price x discount_pct, rounded' AFTER discount_label;

ALTER TABLE invoices
  ADD COLUMN discount_total DECIMAL(12,2) NOT NULL DEFAULT 0.00 COMMENT 'Sum of line discounts; total = subtotal - discount_total + tax_amount' AFTER subtotal;

ALTER TABLE client_subscriptions
  ADD COLUMN discount_pct DECIMAL(5,2) NOT NULL DEFAULT 0.00 COMMENT 'Applied to every period billed' AFTER unit_price,
  ADD COLUMN discount_label VARCHAR(60) NOT NULL DEFAULT '' AFTER discount_pct;
