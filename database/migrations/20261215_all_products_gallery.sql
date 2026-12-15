-- ==============================================================================
-- Populate Visual Gallery & Demos (product_media) for all remaining products (2-8)
-- Idempotent: only inserts rows where (product_id, media_url) does not already exist
-- ==============================================================================

-- Product #2: Leaf-Inserts
INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 2, 'image', 'assets/images/leaflets.jpg', 'High-Density Pharmaceutical Prescribing Information Leaflets (PIL)', 10
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 2 AND `media_url` = 'assets/images/leaflets.jpg');

INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 2, 'image', 'assets/images/facility.jpg', 'Automated Folding & Inline Pharma-Code Verification Line', 20
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 2 AND `media_url` = 'assets/images/facility.jpg');

-- Product #3: Printed Labels
INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 3, 'image', 'assets/images/labels.jpg', 'Precision Cut Pharmaceutical Vial & Container Labels', 10
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 3 AND `media_url` = 'assets/images/labels.jpg');

INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 3, 'image', 'assets/images/prod_tamper_labels.jpg', 'Serialized Barcode & Tamper-Evident Security Labeling', 20
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 3 AND `media_url` = 'assets/images/prod_tamper_labels.jpg');

-- Product #4: Honeycomb Separators
INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 4, 'image', 'assets/images/facility.jpg', 'cGMP Die-Cutting & Partition Converting Facility', 10
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 4 AND `media_url` = 'assets/images/facility.jpg');

INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 4, 'image', 'assets/images/cartons.jpg', 'Integrated Outer Carton & Protective Partition Packaging', 20
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 4 AND `media_url` = 'assets/images/cartons.jpg');

-- Product #5: Pill-Folders
INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 5, 'image', 'assets/uploads/safeclosure-pfs-injection-wallet-with-box.jpg', 'SafeClosure PFS Injection Wallet & Folding Box', 10
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 5 AND `media_url` = 'assets/uploads/safeclosure-pfs-injection-wallet-with-box.jpg');

INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 5, 'image', 'assets/uploads/coldseal-blister-wallet-30-tabs-with-box.jpg', '30-Tablet Dose Adherence Blister Wallet with Carton', 20
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 5 AND `media_url` = 'assets/uploads/coldseal-blister-wallet-30-tabs-with-box.jpg');

-- Product #6: Tamper Evident Cartons & Labels
INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 6, 'image', 'assets/uploads/3d-engravix-carton-security-packaging.jpg', 'Tamper-Evident Carton with Optical Security Seal', 10
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 6 AND `media_url` = 'assets/uploads/3d-engravix-carton-security-packaging.jpg');

INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 6, 'image', 'assets/images/cartons.jpg', 'EN 16679 Compliant Folding Boxboard Security Cartons', 20
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 6 AND `media_url` = 'assets/images/cartons.jpg');

-- Product #7: 3D-Engravix™
INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 7, 'image', 'assets/uploads/3d-engravix-carton-security-packaging.jpg', '3D-Engravix™ Micro-Optic Anti-Counterfeit Security Carton', 10
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 7 AND `media_url` = 'assets/uploads/3d-engravix-carton-security-packaging.jpg');

INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 7, 'image', 'assets/uploads/eivita-2-blister-wallet-with-3d-engravix.jpg', 'Eivita 2 Blister Wallet with 3D-Engravix™ Optical Seal', 20
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 7 AND `media_url` = 'assets/uploads/eivita-2-blister-wallet-with-3d-engravix.jpg');

-- Product #8: ColdSeal Blister Wallet
INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 8, 'image', 'assets/uploads/coldseal-3-individual-blister-wallets.jpg', 'ColdSeal 3 Individual Blister Wallets of 10s', 10
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 8 AND `media_url` = 'assets/uploads/coldseal-3-individual-blister-wallets.jpg');

INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 8, 'image', 'assets/uploads/coldseal-blister-wallet-30-tabs-with-box.jpg', 'ColdSeal 30-Tablet Blister Wallet with Printed Carton', 20
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 8 AND `media_url` = 'assets/uploads/coldseal-blister-wallet-30-tabs-with-box.jpg');

INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 8, 'image', 'assets/uploads/coldseal-jiggle-sealing-roller-tool.jpg', 'ColdSeal Jiggle Roller Hand Sealing Tool', 30
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 8 AND `media_url` = 'assets/uploads/coldseal-jiggle-sealing-roller-tool.jpg');

INSERT INTO `product_media` (`product_id`, `media_type`, `media_url`, `title`, `sort_order`)
SELECT 8, 'image', 'assets/uploads/prod-cold-seal-blister-packaging.jpg', 'Heat-Free Pressure-Sealed ColdSeal Blister Structure', 40
WHERE NOT EXISTS (SELECT 1 FROM `product_media` WHERE `product_id` = 8 AND `media_url` = 'assets/uploads/prod-cold-seal-blister-packaging.jpg');
