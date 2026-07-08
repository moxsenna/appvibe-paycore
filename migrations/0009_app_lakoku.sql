-- Onboard Lakoku app into PayCore (app_id `lakoku`, prefix `LAK`).
-- Webhook & app secrets resolved in code (src/config/env.ts) via
-- LAKOKU_APP_KEY_ID / LAKOKU_APP_SECRET / LAKOKU_WEBHOOK_SECRET (Worker secrets).
INSERT OR IGNORE INTO apps (
  id,
  app_id,
  display_name,
  order_prefix,
  webhook_url,
  webhook_secret_ref,
  allowed_return_urls,
  default_merchant_profile_id,
  status,
  created_at,
  updated_at
) VALUES (
  'app_lakoku',
  'lakoku',
  'Lakoku',
  'LAK',
  'https://lakoku.appvibe.biz.id/api/checkout/webhook',
  'LAKOKU_WEBHOOK_SECRET',
  '["https://lakoku.appvibe.biz.id/payment/return"]',
  'mp_appvibe_default',
  'active',
  0,
  0
);
