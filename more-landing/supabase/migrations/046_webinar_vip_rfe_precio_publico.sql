-- Webinar "Del RFE a la visa" (/webinar-vip-rfe): pasa a precio público, General $67 y VIP $127,
-- con los links de pago públicos del taller (tc_general_payment_link / tc_vip_payment_link).
-- Fecha: 2026-11-25

UPDATE site_settings SET value = '$67 USD', updated_at = now() WHERE key = 'wv_general_price';
UPDATE site_settings SET value = '$127 USD', updated_at = now() WHERE key = 'wv_vip_price';
UPDATE site_settings SET value = coalesce((SELECT value FROM site_settings WHERE key = 'tc_general_payment_link'), ''), updated_at = now()
WHERE key = 'wv_general_payment_link';
UPDATE site_settings SET value = coalesce((SELECT value FROM site_settings WHERE key = 'tc_vip_payment_link'), ''), updated_at = now()
WHERE key = 'wv_vip_payment_link';
