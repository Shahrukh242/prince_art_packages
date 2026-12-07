-- ==============================================================================
-- Round 2 SEO / GEO / AEO Database Synchronization Migration
-- Covers Tasks 2a, 3, 4a, and accurate pages.updated_at for Task 9c
-- ==============================================================================

-- Task 2a: Homepage Slider Card 03 (Printed Labels only — remove Tamper-Evident duplicate)
UPDATE `content_blocks`
SET `content` = 'Printed Labels'
WHERE `block_key` = 'feat_3_title';

UPDATE `content_blocks`
SET `content` = 'Self-adhesive roll labels for vials, bottles and ampoules, with 2D barcode serialization and low-temperature adhesives.'
WHERE `block_key` = 'feat_3_text';

-- Task 3: Standardize all remaining "3D-ENGRAVIX" / "3D Engravix" to "3D-Engravix™"
UPDATE `content_blocks`
SET `content` = REPLACE(REPLACE(REPLACE(`content`, '3D-ENGRAVIX™', '3D-Engravix™'), '3D-ENGRAVIX', '3D-Engravix™'), '3D Engravix', '3D-Engravix™')
WHERE `content` LIKE '%3D-ENGRAVIX%' OR `content` LIKE '%3D Engravix%';

UPDATE `cta_buttons`
SET `label` = REPLACE(REPLACE(`label`, '3D-ENGRAVIX™', '3D-Engravix™'), '3D-ENGRAVIX', '3D-Engravix™')
WHERE `label` LIKE '%3D-ENGRAVIX%';

UPDATE `blog_posts`
SET `content` = REPLACE(REPLACE(`content`, '3D-ENGRAVIX™', '3D-Engravix™'), '3D-ENGRAVIX', '3D-Engravix™'),
    `meta_description` = REPLACE(REPLACE(`meta_description`, '3D-ENGRAVIX™', '3D-Engravix™'), '3D-ENGRAVIX', '3D-Engravix™')
WHERE `content` LIKE '%3D-ENGRAVIX%' OR `meta_description` LIKE '%3D-ENGRAVIX%';

UPDATE `products`
SET `name` = REPLACE(REPLACE(`name`, '3D-ENGRAVIX™', '3D-Engravix™'), '3D-ENGRAVIX', '3D-Engravix™')
WHERE `name` LIKE '%3D-ENGRAVIX%';

-- Task 4a: Optimal meta descriptions for /privacy (153), /terms (148), /compliance (135)
UPDATE `pages`
SET `meta_description` = 'How Prince Art Packages collects and uses the business contact details sent through our quote and inquiry forms. We never sell or lease your information.',
    `updated_at` = NOW()
WHERE `slug` = 'privacy';

UPDATE `pages`
SET `meta_description` = 'Terms for using the Prince Art Packages website, including ownership of our content, logos and proprietary designs such as 3D-Engravix and ColdSeal.',
    `updated_at` = NOW()
WHERE `slug` = 'terms';

UPDATE `pages`
SET `meta_description` = 'Prince Art Packages compliance: ISO 9001:2015 and FSC Chain of Custody certificates, plus our labour welfare and anti-bribery policies.',
    `updated_at` = NOW()
WHERE `slug` = 'compliance';

-- Task 9c: Touch updated_at for pages whose content changed today
UPDATE `pages` SET `updated_at` = NOW() WHERE `slug` IN ('home', 'products', 'innovation');
