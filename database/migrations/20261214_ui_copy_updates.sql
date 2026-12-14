-- ==============================================================================
-- UI Copy Updates Migration (2026-12-14)
-- 1. Contact form submit CTA: "Submit Quotation Request" -> "Submit"
-- 2. Any DB-stored "View Specifications" CTA -> "More Details"
-- ==============================================================================

UPDATE `cta_buttons`
SET `label` = 'Submit'
WHERE `placement` = 'form_submit'
  AND `label` LIKE '%Submit Quotation%';

UPDATE `cta_buttons`
SET `label` = REPLACE(`label`, 'View Specifications', 'More Details')
WHERE `label` LIKE '%View Specifications%';
