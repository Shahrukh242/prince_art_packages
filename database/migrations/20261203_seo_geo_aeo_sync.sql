-- ==============================================================================
-- SEO / GEO / AEO Audit Database Synchronization Migration
-- Safe, idempotent UPDATEs only (zero schema or layout changes)
-- ==============================================================================

-- 1. Settings: canonical base URL, robots.txt sitemap, unified phone, llms.txt
INSERT INTO `settings` (`setting_key`, `setting_value`) VALUES
('site_base_url', 'https://princeartpackages.com')
ON DUPLICATE KEY UPDATE `setting_value` = 'https://princeartpackages.com';

UPDATE `settings`
SET `setting_value` = REPLACE(`setting_value`, 'Sitemap: https://princeartpackages.com/sitemap', 'Sitemap: https://princeartpackages.com/sitemap.xml')
WHERE `setting_key` = 'robots_txt_content'
  AND `setting_value` NOT LIKE '%sitemap.xml%';

UPDATE `settings`
SET `setting_value` = '(021) 35123281'
WHERE `setting_key` = 'company_phone';

UPDATE `settings`
SET `setting_value` = REPLACE(REPLACE(`setting_value`, '+92 21-38893400-3', '(021) 35123281'), '3D-ENGRAVIX™', '3D-Engravix™')
WHERE `setting_key` = 'llms_txt_content';

-- 2. Pages: expand /blog meta description (151 chars) & standardize 3D-Engravix™
UPDATE `pages`
SET `meta_description` = 'Technical articles on pharmaceutical secondary packaging, cGMP compliance, ISO 9001:2015 quality, anti-counterfeiting, and ColdSeal blister innovation.'
WHERE `slug` = 'blog';

UPDATE `pages`
SET `meta_description` = REPLACE(`meta_description`, '3D-ENGRAVIX', '3D-Engravix™')
WHERE `meta_description` LIKE '%3D-ENGRAVIX%';

-- 3. Page Blocks: fix Temper Evident typo, standardize 3D-Engravix™, unify phone numbers
UPDATE `page_blocks`
SET `content_value` = REPLACE(`content_value`, 'Temper Evident', 'Tamper Evident')
WHERE `content_value` LIKE '%Temper Evident%';

UPDATE `page_blocks`
SET `content_value` = REPLACE(`content_value`, '3D-ENGRAVIX™', '3D-Engravix™')
WHERE `content_value` LIKE '%3D-ENGRAVIX™%';

UPDATE `page_blocks`
SET `content_value` = '(021) 35123281'
WHERE `block_key` = 'phone_number';

UPDATE `page_blocks`
SET `content_value` = REPLACE(`content_value`, '+92 21-38893400-3', '(021) 35123281')
WHERE `content_value` LIKE '%+92 21-38893400-3%';

-- 4. Products, Blog Posts, and CTA Buttons: standardize 3D-Engravix™ & Temper Evident
UPDATE `products`
SET `name` = REPLACE(`name`, '3D-ENGRAVIX™', '3D-Engravix™')
WHERE `name` LIKE '%3D-ENGRAVIX™%';

UPDATE `products`
SET `name` = REPLACE(`name`, 'Temper Evident', 'Tamper Evident')
WHERE `name` LIKE '%Temper Evident%';

UPDATE `blog_posts`
SET `content` = REPLACE(`content`, '3D-ENGRAVIX™', '3D-Engravix™'),
    `meta_description` = REPLACE(`meta_description`, '3D-ENGRAVIX', '3D-Engravix™')
WHERE `content` LIKE '%3D-ENGRAVIX%' OR `meta_description` LIKE '%3D-ENGRAVIX%';

UPDATE `cta_buttons`
SET `label` = REPLACE(`label`, '3D-ENGRAVIX™', '3D-Engravix™')
WHERE `label` LIKE '%3D-ENGRAVIX™%';
