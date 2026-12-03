-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: shareddb-i.hosting.stackcp.net
-- Generation Time: Nov 12, 2026 at 07:02 PM
-- Server version: 10.11.19-MariaDB-log
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `princeart-37376455`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','editor') NOT NULL DEFAULT 'editor',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `email`, `password_hash`, `role`, `created_at`) VALUES
(1, 'princeartpackages.com', NULL, '$2y$10$VjOhrdcXIn0ppFOYIBm9IuMfeCQrinw/rdXeot0vdD7mnqeANdMde', 'admin', '2026-08-23 12:51:10'),
(3, 'Shahrukh', NULL, '$2y$10$H5qj.yV9IC1B0pejGEEE0eV90vsb7FYWnbhtESxmhEM0beF0IBoMu', 'admin', '2026-08-24 15:58:19');

-- --------------------------------------------------------

--
-- Table structure for table `blog_posts`
--

CREATE TABLE `blog_posts` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `excerpt` varchar(300) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `meta_title` varchar(160) DEFAULT NULL,
  `meta_description` varchar(300) DEFAULT NULL,
  `is_published` tinyint(1) DEFAULT 0,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blog_posts`
--

INSERT INTO `blog_posts` (`id`, `title`, `slug`, `excerpt`, `content`, `image_path`, `meta_title`, `meta_description`, `is_published`, `published_at`, `created_at`) VALUES
(1, 'ISO 9001:2015 & cGMP Compliance in Pharmaceutical Secondary Packaging', 'iso-9001-cgmp-compliance', 'An in-depth look at how stringent quality management systems and multi-point cGMP line clearance eliminate artwork mix-ups and ensure zero-defect packaging for regulated healthcare markets.', '<h2>The Critical Role of Quality Systems in Secondary Packaging</h2>\n<p>In pharmaceutical secondary packaging, quality is not merely an inspection checkpoint—it is the foundational pillar of patient safety and brand protection. Regulatory health authorities, including the US FDA, EMA, and local drug regulatory bodies, enforce strict Current Good Manufacturing Practices (cGMP) that require secondary packaging converters to maintain the same standards of cleanliness, segregation, and documentation as drug formulation facilities.</p>\n<h3>1. Formal 3-Tier Line Clearance Protocols</h3>\n<p>The primary risk during high-speed printing and converting is the potential for product mix-ups. At Prince Art Packages, every production cell adheres to a documented 3-tier line clearance Standard Operating Procedure (SOP):</p>\n<ul>\n  <li><strong>Pre-Run Clearance:</strong> Complete physical evacuation of all plates, dies, carton waste, and documentation from the previous run.</li>\n  <li><strong>Dual Verification:</strong> Independent inspection and signature sign-off by both the Line Incharge and the Quality Assurance Inspector.</li>\n  <li><strong>Post-Run Reconciliation:</strong> Verification that total sheet inputs equal finished cartons plus documented process waste.</li>\n</ul>\n<h3>2. Spectrophotometric Delta-E Color Control</h3>\n<p>Brand integrity and anti-counterfeiting rely heavily on color consistency. Utilizing closed-loop inline spectrophotometers calibrated to X-Rite Pantone digital libraries, we maintain Delta-E color variances under 1.5 across millions of printed cartons.</p>\n<h3>3. Complete Batch Manufacturing Records (BMR)</h3>\n<p>Every delivered shipment is accompanied by a formal Certificate of Analysis (CoA) and Batch Manufacturing Record detailing machine operators, substrate lot numbers, ink batch certificates, and optical scan logs.</p>', 'assets/images/prod_cartons.jpg', 'ISO 9001:2015 & cGMP Compliance in Pharma Packaging | Prince Art Packages', 'Comprehensive guide to cGMP line clearance, ISO 9001:2015 quality management, and batch traceability in pharmaceutical secondary packaging.', 1, '2026-02-15 05:00:00', '2026-08-24 23:03:48'),
(2, 'Anti-Counterfeiting Innovations: From Tamper-Evident Seals to 3D-Engravix™', 'anti-counterfeiting-innovations', 'Exploring multi-layered pharmaceutical security architectures combining EN 16679 tamper verification features with ambient-light 3D micro-optic carton authentication.', '<h2>Combating Falsified Medicines with Multi-Layered Packaging Security</h2>\n<p>The global trade in counterfeit pharmaceuticals poses an existential threat to patient health and pharmaceutical brand equity. Meeting the stringent mandates of the European Falsified Medicines Directive (Directive 2011/62/EU) and US DSCSA requires a multi-layered anti-tampering and authentication strategy.</p>\n<h3>1. EN 16679 Tamper Verification Features</h3>\n<p>European Standard EN 16679:2014 specifies verification features for medicinal packaging. We engineer high-bond virgin boxboards with precision-scored tear flaps and frangible security seals that guarantee irreversible visible carton damage upon first opening.</p>\n<h3>2. 3D-Engravix™ Proprietary Optical Security</h3>\n<p>While serial 2D DataMatrix barcodes verify supply chain nodes, doctors, pharmacists, and patients require instant, tool-free verification at point-of-dispense. 3D-Engravix™ is our proprietary optical security feature embedded directly onto printed paperboard cartons during inline converting:</p>\n<ul>\n  <li><strong>Ambient Light Verification:</strong> 100% visual inspection under normal room light—zero smartphone apps or UV torches required.</li>\n  <li><strong>Kinetic Motion Effects:</strong> Dynamic spinning blade and multi-axis light motion illusions that cannot be replicated by commercial color scanners.</li>\n  <li><strong>Angle-Dependent Color Shift:</strong> Color-shifting seals that transform from deep violet to emerald green upon tilting.</li>\n</ul>', 'assets/images/engravix.jpg', 'Pharma Anti-Counterfeiting & 3D-Engravix™ | Prince Art Packages', 'Learn how EN 16679 tamper-evident cartons and 3D-Engravix™ optical security protect pharmaceutical supply chains against counterfeiting.', 1, '2026-02-18 06:30:00', '2026-08-24 23:03:48'),
(4, 'Optimizing High-Density Prescribing Leaflets (PIL) for Automated Inserters', 'optimizing-prescribing-leaflets-pil', 'How lightweight 27–60 GSM bible papers, cross-folding geometry, wafer tabs, and 100% optical Pharma-Code scanners prevent carton jamming on high-speed inserter carousels.', '<h2>Engineering Compact Patient Information Leaflets (PIL)</h2>\n<p>As global regulatory authorities mandate increasingly exhaustive clinical trial data, contraindications, and multi-language dosing guidelines, pharmaceutical brand owners face the challenge of inserting massive amounts of text into small secondary carton footprints.</p>\n<h3>1. Substrate Selection: 27 to 60 GSM High-Opacity Papers</h3>\n<p>Standard commercial papers cause thick folding spines and spring-back expansion that jam automated cartoning lines. We utilize specialized medical-grade thin-print paper (27 to 60 GSM) featuring exceptional mechanical tensile strength and high opacity that prevents ink show-through even with heavy typography.</p>\n<h3>2. Miniature Outsert Folding & Wafer Tab Sealing</h3>\n<p>Pre-folded miniature outserts sealed with clear fugitive adhesive wafer tabs ensure the leaflet remains flat and rigid. This allows robotic pick-and-place inserter carousels (such as GUK and Vijuk) to feed up to 350 leaflets per minute with zero double-feed errors.</p>\n<h3>3. 100% Optical Pharma-Code Vision Verification</h3>\n<p>To eliminate the catastrophic hazard of leaflet mix-ups between similar product dosages, our folding lines feature 100% inline optical sensors scanning miniature Pharma-Codes and 2D barcodes on every single fold pass. Any unmatched sheet is immediately rejected via high-speed pneumatic blowers.</p>', 'assets/images/prod_leaflets.jpg', 'Prescribing Leaflets & Miniature Outserts Engineering | Prince Art Packages', 'Technical guidelines on folding geometry, wafer seals, and 27-60 GSM medical papers for high-speed cartoning insertion.', 1, '2026-02-22 04:15:00', '2026-09-03 14:03:19'),
(5, 'Sustainable Secondary Packaging: Transitioning to ColdSeal Blister Wallets', 'sustainable-coldseal-blister-wallets', 'Why heat-free pressure bonding protects temperature-sensitive APIs and probiotics while cutting plastic packaging volume by up to 50% compared to rigid plastic clamshells.', '<h2>Heat-Free, Eco-Friendly Secondary Blister Packaging</h2>\n<p>Pharmaceutical manufacturers are under dual pressure: reducing single-use plastic packaging waste while protecting delicate active pharmaceutical ingredients (APIs) from thermal degradation. Traditional heat-sealed blister clamshells require high sealing temperatures (140°C to 180°C) that risk degrading live probiotic strains, peptides, and temperature-sensitive molecules.</p>\n<h3>1. The ColdSeal Advantage</h3>\n<p>ColdSeal Blister Wallets bond two coated paperboard layers utilizing cohesive pressure pinch-rollers without applying thermal heat. The drug cavity remains at room temperature throughout packaging, ensuring 100% API potency preservation.</p>\n<h3>2. 50% Plastic Reduction</h3>\n<p>By replacing heavy thermoformed plastic clamshells and vinyl packaging with certified FSC virgin paperboard, ColdSeal reduces plastic consumption by up to 50% while offering superior recyclable credentials.</p>\n<h3>3. Built-In Dose Adherence & Child-Resistance</h3>\n<p>ColdSeal wallets provide an expansive paperboard canvas for printed day-by-day calendar grids (7-day, 14-day, 28-day) that dramatically improve patient therapy adherence. Furthermore, child-resistant push-tab locking mechanisms can be integrated to meet ISO 8317 safety compliance.</p>', 'assets/images/coldseal.jpg', 'ColdSeal Blister Wallets: Sustainable Heat-Free Packaging | Prince Art Packages', 'Discover how ColdSeal pressure-sealed paperboard wallets protect heat-labile APIs and reduce plastic usage by 50%.', 1, '2026-02-25 09:20:00', '2026-09-03 14:03:19'),
(6, 'Small-Diameter Vial & Ampoule Labeling: Overcoming Flagging and Low-Temp Adhesion', 'small-diameter-vial-ampoule-labeling', 'Engineering self-adhesive roll labels with high initial tack, curve-conformable face-stocks, and deep-freeze (-80°C) adhesives for cold-chain biologics and injectables.', '<h2>Solving Curve Memory & Adhesion Challenges on Liquid Injectables</h2>\n<p>Labeling small-diameter pharmaceutical glass containers (such as 1ml–5ml ampoules, 2R–10R vaccine vials, and ophthalmic droppers) presents severe mechanical challenges. High face-stock stiffness causes label edges to spring open (known as \"label flagging\"), risking carton jams and lost regulatory batch identification.</p>\n<h3>1. Tight Curve-Conformable Face-Stocks</h3>\n<p>We formulate specialized semi-gloss papers and pliable polypropylene (BOPP) films with low bending stiffness and high flexibility. These materials wrap tightly around radii as small as 7 mm without memory rebound.</p>\n<h3>2. Deep-Freeze (-80°C) Cold-Chain Adhesives</h3>\n<p>Biological medications, mRNA therapies, and vaccines are stored in cryogenic and ultra-low temperature freezers (-20°C to -80°C). Our medical-grade acrylic adhesives maintain high cohesion and peel strength under deep-freeze conditions without crystallizing or peeling.</p>\n<h3>3. Inline Serialization Compatibility</h3>\n<p>All roll labels feature thermal-transfer and inkjet-receptive top-coatings engineered for non-smear 2D DataMatrix coding at high labeling machine speeds exceeding 400 containers per minute.</p>', 'assets/images/prod_labels.jpg', 'Small Diameter Vial & Ampoule Labeling Engineering | Prince Art Packages', 'Overcome label flagging and cold-chain delamination with engineered self-adhesive roll labels for vials, ampoules, and droppers.', 1, '2026-02-28 11:45:00', '2026-09-03 14:03:19'),
(7, 'Eliminating Transit Breakage in Glass Ampoules with Honeycomb Separators', 'eliminating-transit-breakage-glass-ampoules', 'A comparative impact analysis of engineered paperboard honeycomb cell grids vs EPS foam partitions in cleanroom packaging halls and export logistics.', '<h2>Protecting Fragile Liquid Parenterals During Multi-Modal Export</h2>\n<p>Sterile glass ampoules and liquid vials are exceptionally vulnerable to transit vibration shock, glass-to-glass scuffing, and hairline micro-fractures during road, rail, and sea shipping. Even a single broken ampoule can contaminate an entire master shipper carton with liquid and glass shards.</p>\n<h3>1. Multi-Axis Shock Absorption with Honeycomb Grid Cells</h3>\n<p>Prince Art Packages manufactures engineered paperboard honeycomb partitions and collapsible interlocking grid dividers. By encapsulating each container within its own structural cushioned cell (10, 20, 50, or 100-cell matrices), glass-to-glass contact is completely prevented.</p>\n<h3>2. Cleanroom Particulate Compatibility</h3>\n<p>Unlike expanded polystyrene (EPS) foam and cheap strawboards that shed static-charged dust particles inside clean packaging halls, our honeycomb partitions are manufactured from low-dust, solid bleached Kraftliner board conforming to cGMP air cleanliness standards.</p>\n<h3>3. Sustainable Export Compliance</h3>\n<p>Many international export destinations impose strict plastic packaging bans. Honeycomb paperboard separators are 100% biodegradable, recyclable, and compliant with FSC sustainable packaging standards.</p>', 'assets/images/prod_honeycomb.jpg', 'Glass Ampoule Protection & Honeycomb Dividers | Prince Art Packages', 'Prevent transit breakage and particle shedding in sterile injectables using engineered paperboard honeycomb separators.', 1, '2026-03-02 03:30:00', '2026-09-03 14:03:19');

-- --------------------------------------------------------

--
-- Table structure for table `case_studies`
--

CREATE TABLE `case_studies` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `summary` varchar(300) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `is_published` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `content_blocks`
--

CREATE TABLE `content_blocks` (
  `id` int(11) NOT NULL,
  `page_id` int(11) NOT NULL,
  `block_key` varchar(100) NOT NULL,
  `block_type` enum('text','richtext','image') NOT NULL DEFAULT 'text',
  `content` text DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `content_blocks`
--

INSERT INTO `content_blocks` (`id`, `page_id`, `block_key`, `block_type`, `content`, `sort_order`) VALUES
(9, 2, 'history_text', 'richtext', 'test001', 0),
(10, 2, 'mission_text', 'richtext', 'test001', 0),
(34, 2, 'ddadsad', 'text', 'dasdsadsad', 20),
(42, 2, 'section1_body', 'text', 'test001\r\n', 50),
(44, 2, 'unit1_address', 'text', 'ST-1, Sector 38, Korangi Creek Industrial Park, Karachi, Pakistan.', 70),
(46, 2, 'page_eyebrow', 'text', 'Corporate History & Facilities', 10),
(47, 2, 'page_title', 'text', 'Prince Art Packages (Private) Limited', 20),
(48, 2, 'page_intro', 'text', 'Prince Art Packages has evolved into a premier ISO 9001:2015 and FSC certified manufacturer of pharmaceutical secondary packaging in Pakistan.', 30),
(49, 2, 'section1_heading', 'text', 'test001', 40),
(50, 2, 'locations_heading', 'text', 'test001\r\n', 60),
(51, 2, 'unit2_address', 'text', 'Opposite Masco, Main Korangi Creek Road, Karachi, Pakistan.', 80),
(59, 1, 'trust_1_title', 'text', 'ISO 9001:2015 Certified', 30),
(60, 1, 'trust_1_text', 'text', 'Cert No. KQ.2025.5393 (ASCERT)', 35),
(61, 1, 'trust_2_title', 'text', 'FSC Chain of Custody', 40),
(62, 1, 'trust_2_text', 'text', 'Cert No. RR-COC-003348 (FSC-C222205)', 45),
(63, 1, 'trust_3_title', 'text', 'cGMP Compliant', 50),
(64, 1, 'trust_3_text', 'text', 'Strict Line Clearance & QA', 55),
(65, 1, 'trust_4_title', 'text', 'Unit 1 & Unit 2 Plants', 60),
(66, 1, 'trust_4_text', 'text', 'Korangi Creek Industrial Park', 65),
(67, 1, 'capability_subtitle', 'text', 'Manufacturing Capabilities', 70),
(68, 1, 'capability_title', 'text', 'Comprehensive Pharmaceutical Packaging Solutions', 75),
(69, 1, 'feat_1_title', 'text', 'Printed Cartons', 85),
(70, 1, 'feat_1_text', 'text', 'Reverse tuck, crash lock, tamper-evident, and child-resistant cartons printed on food & pharma-grade virgin board.', 90),
(71, 1, 'feat_2_title', 'text', 'Leaf-Inserts', 95),
(72, 1, 'feat_2_text', 'text', 'Ultra-thin 27gsm to 60gsm prescribing information inserts, cross-folded or miniature outserts for automated packaging lines.', 100),
(73, 1, 'feat_3_title', 'text', 'Printed Labels & Tamper-Evident', 105),
(74, 1, 'feat_3_text', 'text', 'Self-adhesive roll labels for vials, bottles, ampoules, and destructible tamper-evident security seals with 2D barcode serialization.', 110),
(75, 1, 'banner_eyebrow', 'text', 'FEATURED INNOVATIONS', 115),
(76, 1, 'banner_title', 'text', 'ColdSeal Blister Wallet & 3D-Engravix™ Security', 120),
(77, 1, 'banner_text', 'text', 'Discover our proprietary anti-counterfeit optical security technology (3D-Engravix™) and pressure-sealed eco packaging (ColdSeal Blister Wallet) that reduces plastic/foil footprint by up to 50%.', 125),
(78, 1, 'banner_image', 'image', 'assets/images/coldseal.jpg', 130),
(79, 2, 'facility_image', 'image', 'assets/images/facility.jpg', 90),
(80, 6, 'page_subtitle', 'text', 'Manufacturing Product Range', 10),
(81, 6, 'page_title', 'text', 'Pharmaceutical Secondary Packaging Products', 20),
(82, 6, 'page_intro', 'text', 'Purpose-engineered packaging solutions manufactured under ISO 9001:2015 and cGMP guidelines for regulated formulation plants.', 30),
(83, 6, 'p1_tag', 'text', 'SECONDARY PACKAGING', 40),
(84, 6, 'p1_title', 'text', 'Printed Cartons', 45),
(85, 6, 'p1_desc', 'text', 'Precision-printed paperboard Printed Cartons engineered for automated high-speed packaging lines. Available in reverse tuck, crash lock, and custom dividers.', 50),
(86, 6, 'p1_image', 'image', 'assets/images/prod_cartons.jpg', 55),
(87, 6, 'p2_tag', 'text', 'PATIENT INFORMATION', 60),
(88, 6, 'p2_title', 'text', 'Leaf-inserts', 65),
(89, 6, 'p2_desc', 'text', 'Prescribing information leaflets (PIL) and patient instruction inserts folded to precise dimensions for automated cartoning line insertion.', 70),
(90, 6, 'p2_image', 'image', 'assets/images/prod_leaflets.jpg', 75),
(91, 6, 'p3_tag', 'text', 'CONTAINER LABELING', 80),
(92, 6, 'p3_title', 'text', 'Printed Labels', 85),
(93, 6, 'p3_desc', 'text', 'High-precision self-adhesive roll labels for pharmaceutical bottles, vials, ampoules, and IV containers with serialization barcode compatibility.', 90),
(94, 6, 'p3_image', 'image', 'assets/images/prod_labels.jpg', 95),
(95, 6, 'p4_tag', 'text', 'PROTECTIVE PARTITIONS', 100),
(96, 6, 'p4_title', 'text', 'Honeycomb Separators', 105),
(97, 6, 'p4_desc', 'text', 'Protective cardboard honeycomb dividers and grid partitions designed to safeguard glass ampoules and liquid vials against transit breakage.', 110),
(98, 6, 'p4_image', 'image', 'assets/images/prod_honeycomb.jpg', 115),
(99, 6, 'p5_tag', 'text', 'DOSE ADHERENCE', 120),
(100, 6, 'p5_title', 'text', 'Pill-folders', 125),
(101, 6, 'p5_desc', 'text', 'Paperboard medicine packaging wallets with integrated dose-tracking calendar compartments engineered to support patient medication adherence.', 130),
(102, 6, 'p5_image', 'image', 'assets/images/prod_pill_folders.jpg', 135),
(103, 6, 'p6_tag', 'text', 'SECURITY SEALS', 140),
(104, 6, 'p6_title', 'text', 'Tamper Evident Cartons & Labels', 145),
(105, 6, 'p6_desc', 'text', 'Destructible security seals and tamper-evident carton structures that provide immediate, irreversible visual evidence if packaging has been breached.', 150),
(106, 6, 'p6_image', 'image', 'assets/images/prod_tamper_labels.jpg', 155),
(107, 6, 'p7_tag', 'text', 'OPTICAL ANTI-COUNTERFEIT', 160),
(108, 6, 'p7_title', 'text', '3D-Engravix™', 165),
(109, 6, 'p7_desc', 'text', 'Proprietary micro-structured optical security feature integrated directly onto Printed Cartons for instant visual authentication under ambient light.', 170),
(110, 6, 'p7_image', 'image', 'assets/images/engravix.jpg', 175),
(111, 6, 'p8_tag', 'text', 'PRESSURE-SEALED ECO PACKAGING', 180),
(112, 6, 'p8_title', 'text', 'Cold-seal Wallet', 185),
(113, 6, 'p8_desc', 'text', 'Pressure-sealed (non-heat-sealed) paperboard blister packaging wallet encapsulating blister cards without applying heat to temperature-sensitive medicine.', 190),
(114, 6, 'p8_image', 'image', 'assets/images/coldseal.jpg', 195),
(115, 7, 'hero_eyebrow', 'text', 'GLOBAL PACKAGING EXPERTISE & ADVISORY', 10),
(116, 7, 'hero_title', 'text', 'Packaging Consultant', 20),
(117, 7, 'hero_lead', 'text', 'We provide our experienced consultancy services internationally to developing the right packaging solution for your brand.', 30),
(118, 7, 'infra_eyebrow', 'text', 'PRODUCTION DEPARTMENTS', 40),
(119, 7, 'infra_title', 'text', 'Manufacturing Infrastructure', 50),
(120, 7, 'infra_desc', 'text', 'From printing and surface finishing to precision converting, our production infrastructure brings critical packaging processes together under one manufacturing operation.', 60),
(121, 7, 'dept1_badge', 'text', '01 • PRINTING', 70),
(122, 7, 'dept1_spec', 'text', '1–6 Color', 75),
(123, 7, 'dept1_title', 'text', '15 Printing Machines', 80),
(124, 7, 'dept1_desc', 'text', 'Sheetfed offset printing infrastructure supporting consistent, high-volume production across pharmaceutical packaging requirements.', 85),
(125, 7, 'dept1_image', 'image', 'assets/images/prod_labels.jpg', 90),
(126, 7, 'dept2_badge', 'text', '02 • SURFACE FINISHING', 95),
(127, 7, 'dept2_spec', 'text', '3 Finishing Processes', 100),
(128, 7, 'dept2_title', 'text', 'Coatings & Surface Finishing', 105),
(129, 7, 'dept2_desc', 'text', 'Multiple coating processes provide flexibility across substrates, finishes and packaging requirements.', 110),
(130, 7, 'dept2_image', 'image', 'assets/images/engravix.jpg', 115),
(131, 7, 'dept3_badge', 'text', '03 • CONVERTING', 120),
(132, 7, 'dept3_spec', 'text', '6 Units', 125),
(133, 7, 'dept3_title', 'text', 'Die Cutting & Creasing', 130),
(134, 7, 'dept3_desc', 'text', 'Dedicated die cutting and creasing capacity supporting accurate carton conversion and repeatable production output.', 135),
(135, 7, 'dept3_image', 'image', 'assets/images/prod_cartons.jpg', 140),
(136, 7, 'dept4_badge', 'text', '04 • CARTON ASSEMBLY', 145),
(137, 7, 'dept4_spec', 'text', '2 Units', 150),
(138, 7, 'dept4_title', 'text', 'Folding & Gluing', 155),
(139, 7, 'dept4_desc', 'text', 'Folding and gluing capability designed for efficient carton conversion and dependable production continuity.', 160),
(140, 7, 'dept4_image', 'image', 'assets/images/coldseal.jpg', 165),
(141, 7, 'dept5_badge', 'text', '05 • LEAFLET PROCESSING', 170),
(142, 7, 'dept5_spec', 'text', '4 Units', 175),
(143, 7, 'dept5_title', 'text', 'Paper Folding', 180),
(144, 7, 'dept5_desc', 'text', 'Dedicated paper folding capacity supporting pharmaceutical leaflets and folded printed materials.', 185),
(145, 7, 'dept5_image', 'image', 'assets/images/prod_leaflets.jpg', 190),
(146, 7, 'dept6_badge', 'text', '06 • STOCK PREPARATION', 195),
(147, 7, 'dept6_spec', 'text', '8 Units', 200),
(148, 7, 'dept6_title', 'text', 'Paper & Board Cutting', 205),
(149, 7, 'dept6_desc', 'text', 'Precision cutting infrastructure supporting paper and board preparation throughout the production process.', 210),
(150, 7, 'dept6_image', 'image', 'assets/images/prod_honeycomb.jpg', 215),
(151, 7, 'scale_title', 'text', 'Built to Keep Production Moving.', 220),
(152, 7, 'scale_desc', 'text', 'Integrated printing, coating, cutting, converting and finishing capabilities provide the production infrastructure required for high-volume pharmaceutical packaging.', 225),
(153, 7, 'scale_cartons', 'text', '8–10 Million', 230),
(154, 7, 'scale_leaflets', 'text', '23–25 Million', 235),
(155, 7, 'cta_title', 'text', 'Planning Your Next Packaging Run?', 240),
(156, 7, 'cta_desc', 'text', 'Share your packaging specification, expected volume and production timeline with our team.', 245),
(157, 4, 'page_subtitle', 'text', 'Proprietary Technology', 10),
(158, 4, 'page_title', 'text', 'Advanced Packaging Innovations & Security Features', 20),
(159, 4, 'page_intro', 'text', 'Protecting patient safety, brand integrity, and supply chain authenticity through cutting-edge packaging engineering.', 30),
(160, 4, 'coldseal_badge', 'text', 'PATENT-PENDING ECO INNOVATION', 40),
(161, 4, 'coldseal_title', 'text', 'ColdSeal Blister Wallet', 50),
(162, 4, 'coldseal_desc', 'richtext', '<p>ColdSeal Blister Wallet is a pressure-sealed (non-heat-sealed) blister packaging system encapsulated between paperboard layers.</p><ul style=\"padding-left:1.25rem; color:var(--text-body); margin: 1rem 0;\"><li><strong>50% Material Reduction:</strong> Reduces plastic and aluminum foil usage by up to 50% compared to traditional rigid blisters.</li><li><strong>Child-Resistant & Senior-Friendly:</strong> Engineered latch mechanisms compliant with safety standards.</li><li><strong>Dose Compliance Tracking:</strong> Integrated calendar layout for patient compliance adherence.</li><li><strong>Available Formats:</strong> Wallet format, Box format, and Card format.</li><li><strong>Applications:</strong> Tablets/capsules, pre-filled syringes/pens, ampoules/vials, droppers.</li></ul>', 60),
(163, 4, 'coldseal_image', 'image', 'assets/images/coldseal.jpg', 70),
(164, 4, 'engravix_badge', 'text', 'OPTICAL ANTI-COUNTERFEIT SECURITY', 80),
(165, 4, 'engravix_title', 'text', '3D-Engravix™ Optical Technology', 90),
(166, 4, 'engravix_desc', 'richtext', '<p>3D-Engravix™ is an advanced optical security feature integrated directly onto pharmaceutical Printed Cartons during manufacturing.</p><p><strong>Zero Equipment Needed:</strong> Authentication is 100% visual under ambient light. Pharmacists, distributors, healthcare professionals, and patients require NO scanner, smartphone app, or reader device.</p><h4 style=\"margin-top:1rem;\">Authentication Principles:</h4><ol style=\"padding-left:1.25rem; color:var(--text-body); font-size:0.9rem;\"><li><strong>Micro-Optic Motion:</strong> Spinning blade, flowing motion, and travelling light effects when tilted.</li><li><strong>Flip Effect:</strong> Seamless visual transformation between objects when package is tilted vertically.</li><li><strong>Seal-Base Color Shift:</strong> Angle-dependent color shift (e.g. violet-purple to emerald-green shift).</li></ol>', 100),
(167, 4, 'engravix_image', 'image', 'assets/images/engravix.jpg', 110),
(168, 4, 'suite_title', 'text', 'Security & Value Additions Suite', 120),
(169, 4, 'suite_subtitle', 'text', 'In-house specialized security printing and finishing techniques', 130),
(170, 8, 'page_subtitle', 'text', 'Regulatory Assurance', 10),
(171, 8, 'page_title', 'text', 'Quality Certifications & In-House Testing Laboratory', 20),
(172, 8, 'page_intro', 'text', 'Verified international quality management certifications and cGMP audit compliance documentation.', 30),
(173, 8, 'iso_title', 'text', 'ISO 9001:2015 Quality Management System', 40),
(174, 8, 'iso_cert_no', 'text', 'KQ.2025.5393', 50),
(175, 8, 'iso_body', 'text', 'ASCERT Certification and Training Services LLC', 60),
(176, 8, 'iso_accreditation', 'text', 'MSCB-223', 70),
(177, 8, 'iso_scope', 'text', 'Scope: Purchasing of paper materials, production and sales of pharmaceutical secondary packaging products.', 80),
(178, 8, 'fsc_title', 'text', 'FSC Chain of Custody Certification', 90),
(179, 8, 'fsc_cert_no', 'text', 'RR-COC-003348', 100),
(180, 8, 'fsc_license', 'text', 'FSC-C222205', 110),
(181, 8, 'fsc_validity', 'text', 'FSC-STD-40-004 (Validity: 19 Nov 2025 – 18 Nov 2030)', 120),
(182, 8, 'fsc_scope', 'text', 'Scope: FSC 100%, FSC Mix, and FSC Recycled paper product manufacturing and supply.', 130),
(183, 8, 'lab_title', 'text', 'Our Quality Control Laboratory (OurLAB)', 140),
(184, 8, 'lab_desc', 'text', 'Our in-house laboratory is equipped with the latest pantone & spectrophotometer color controlling/measuring devices to develop exact color recipes, shades, ink-rub resistance testing, and moisture analysis according to client pharmaceutical requirements.', 150),
(185, 8, 'banner_title', 'text', 'Have a Compliance or Audit Question?', 160),
(186, 8, 'banner_desc', 'text', 'Our technical team can walk you through our full quality documentation on request.', 170),
(187, 9, 'page_subtitle', 'text', 'Target Sectors', 10),
(188, 9, 'page_title', 'text', 'Industries We Serve', 20),
(189, 9, 'page_intro', 'text', 'Specialized secondary packaging manufacturing tailored for regulated formulation plants.', 30),
(190, 9, 'ind1_title', 'text', 'Commercial Pharmaceuticals', 40),
(191, 9, 'ind1_desc', 'text', 'Prescription solid orals, liquids, parenterals, and topical formulations requiring strict cGMP compliance.', 50),
(192, 9, 'ind2_title', 'text', 'Healthcare & OTC Products', 60),
(193, 9, 'ind2_desc', 'text', 'Consumer healthcare products, vitamin supplements, and over-the-counter medicine boxes.', 70),
(194, 9, 'ind3_title', 'text', 'Biologics & Medical Devices', 80),
(195, 9, 'ind3_desc', 'text', 'Cold-chain insulated partitions, sterile syringe packaging cards, and high-density labels.', 90),
(196, 9, 'banner_title', 'text', 'Don\'t See Your Industry Listed?', 100),
(197, 9, 'banner_desc', 'text', 'We work with a wide range of regulated manufacturers — talk to us about your specific packaging needs.', 110),
(198, 14, 'page_subtitle', 'text', 'Client Performance Metrics', 10),
(199, 14, 'page_title', 'text', 'Case Studies & Manufacturing Results', 20),
(200, 14, 'page_intro', 'text', 'Anonymized performance highlights illustrating our zero-defect delivery standards for pharmaceutical clients.', 30),
(201, 14, 'cs1_tag', 'text', 'CASE STUDY #201', 40),
(202, 14, 'cs1_title', 'text', '99.98% Defect-Free Delivery for Multinational Packaging Audit', 50),
(203, 14, 'cs1_challenge', 'text', 'High-speed automated line jamming caused by carton creasing variation.', 60),
(204, 14, 'cs1_solution', 'text', 'Re-engineered grain direction and score depth on 300 gsm FBB board.', 70),
(205, 14, 'cs1_result', 'text', 'Zero carton line jams across 15M units delivered.', 80),
(206, 14, 'cs2_tag', 'text', 'CASE STUDY #202', 90),
(207, 14, 'cs2_title', 'text', 'Zero Mix-Up Outsert Leaflet Scanning System', 100),
(208, 14, 'cs2_challenge', 'text', 'Mandate requiring 100% barcode verification on miniature outsert leaflets.', 110),
(209, 14, 'cs2_solution', 'text', 'Integrated Pharma Code sensor scanning on miniature folding equipment.', 120),
(210, 14, 'cs2_result', 'text', 'Passed 6 consecutive regulatory audits with zero mix-up findings.', 130),
(211, 5, 'page_subtitle', 'text', 'Get in Touch', 10),
(212, 5, 'intro_heading', 'text', 'with our Experienced Technical Team', 20),
(213, 5, 'intro_text', 'text', 'We have readily available solutions and samples according to requirement.', 30),
(214, 5, 'form_title', 'text', 'How to Contact us', 40),
(215, 5, 'form_subtitle', 'text', 'Fill out the form below to receive a formal technical quotation or schedule a plant audit.', 50),
(216, 5, 'company_name', 'text', 'Prince Art Packages (Private) Limited', 60),
(217, 5, 'company_subtitle', 'text', '', 70),
(218, 5, 'unit1_address', 'text', 'ST-1, Sector 38, Korangi Creek Industrial Park, Karachi, Pakistan.', 80),
(219, 5, 'unit2_address', 'text', 'Opposite Masco, Main Korangi Creek Road, Karachi, Pakistan.', 90),
(220, 5, 'phone_number', 'text', '(021) 35123281', 100),
(221, 5, 'email_address', 'text', 'info@princeartpackages.com', 110),
(222, 12, 'page_title', 'text', 'Privacy Policy', 10),
(223, 12, 'page_body', 'richtext', '<p>Prince Art Packages (Private) Limited respects your privacy and is committed to protecting your personal information. This Privacy Policy outlines how we handle information collected through our website, quote requests, and client communications.</p><p>We collect basic business contact details (name, email, company, phone) submitted voluntarily through our quotation and inquiry forms. This information is strictly used for commercial communication, technical specification evaluations, and client order execution. We do not sell or lease your information to third parties.</p>', 20),
(224, 13, 'page_title', 'text', 'Terms & Conditions', 10),
(225, 13, 'page_body', 'richtext', '<p>Welcome to the official website of Prince Art Packages (Private) Limited. By accessing and using this website, you agree to comply with and be bound by the terms and conditions outlined herein.</p><p>All content, specifications, logos, and proprietary features (including 3D-Engravix™ and ColdSeal designs) are intellectual property of Prince Art Packages (Private) Limited. Unauthorized copying, reproduction, or redistribution is strictly prohibited.</p>', 20),
(226, 11, 'page_subtitle', 'text', 'PACKAGING INSIGHTS & TECHNICAL ARTICLES', 10),
(227, 11, 'page_title', 'text', 'Pharmaceutical Packaging Insights', 20),
(228, 11, 'page_intro', 'text', 'Technical publications, regulatory compliance guidelines, and anti-counterfeiting innovations from Prince Art Packages (Private) Limited.', 30),
(229, 1, 'hero_title', 'text', 'Precision Pharmaceutical Secondary Packaging Engineered for Global Audit Compliance', 10),
(230, 1, 'hero_subtitle', 'text', 'ISO 9001:2015 certified manufacturer of Printed Cartons, leaf-inserts, printed labels, ColdSeal blister wallets, and 3D-Engravix™ optical anti-counterfeit security packaging based in Korangi Creek Industrial Park, Karachi.', 20),
(231, 1, 'hero_image', 'image', 'assets/uploads/coldseal-3-individual-blister-wallets.jpg', 25),
(232, 1, 'capability_intro', 'text', 'Purpose-engineered paperboard packaging, precision inserts, self-adhesive roll labels, and proprietary security features.', 80),
(257, 2, 'intro_subtitle', 'text', 'Company Introduction', 32),
(258, 2, 'intro_title', 'text', 'Who We Are', 33),
(259, 2, 'intro_overview', 'richtext', 'Prince Art Packages is a pharmaceutical secondary packaging manufacturer focused on delivering reliable, precision-engineered <a href=\"products.php\" class=\"text-link\">pharmaceutical packaging solutions</a> for pharmaceutical and healthcare companies.', 34),
(260, 2, 'intro_narrative', 'text', 'Operating two cGMP-aligned manufacturing plants in Korangi Creek Industrial Park, Karachi, we combine more than 40 years of industrial heritage with state-of-the-art multi-color offset printing, precision converting, and in-house laboratory quality controls to ensure zero-defect secondary packaging for regulated domestic and export healthcare markets.', 35),
(261, 2, 'pillar_1_title', 'text', '40+ Years of Industry Experience', 36),
(262, 2, 'pillar_1_desc', 'text', 'Founded with over four decades of print craftsmanship, our company has transformed into an advanced secondary pharmaceutical packaging producer.', 37),
(263, 2, 'pillar_2_title', 'text', 'Pharmaceutical Packaging Specialization', 38),
(264, 2, 'pillar_2_desc', 'text', 'Our primary business is 100% focused on pharmaceutical secondary packaging. Production lines are purpose-built to eliminate cross-contamination, prevent mix-ups, and run seamlessly on high-speed automated cartoning lines.', 39),
(265, 2, 'pillar_3_title', 'text', 'Dual Manufacturing Locations', 40),
(266, 2, 'pillar_3_desc', 'text', 'Operating two modern industrial facilities in Korangi Creek Industrial Park, Karachi (Unit 1: Sector 38 and Unit 2: Opposite Masco, Main Korangi Creek Road), providing built-in production redundancy and risk-mitigated supply chains.', 41),
(267, 2, 'pillar_4_title', 'text', 'Comprehensive Product Portfolio', 42),
(268, 2, 'pillar_4_desc', 'text', 'Manufacturing Printed Cartons (reverse tuck, crash-lock), 27–60gsm prescribing inserts/outserts, printed self-adhesive roll labels, ColdSeal blister wallets, tamper-evident seals, and 3D-Engravix™ security packaging.', 43),
(269, 2, 'pillar_5_title', 'text', 'Regulated Healthcare Markets', 44),
(270, 2, 'pillar_5_desc', 'text', 'Proudly supplying commercial pharmaceutical manufacturers (solid orals, parenterals, syrups), OTC and consumer healthcare brands, hospitals, medical device companies, and regulated international export markets.', 45),
(271, 2, 'pillar_6_title', 'text', 'Uncompromising Quality Commitment', 46),
(272, 2, 'pillar_6_desc', 'text', 'ISO 9001:2015 certified (Cert No. KQ.2025.5393 - ASCERT) and FSC Chain of Custody certified (FSC-C222205). Governed by cGMP line clearance, batch traceability, and full in-house testing laboratory verification.', 47),
(273, 2, 'sec3_subtitle', 'text', 'INFRASTRUCTURE & CAPACITY', 48),
(274, 2, 'journey_subtitle', 'text', 'Company Journey & Experience', 100),
(275, 2, 'journey_title', 'text', 'Built on Decades of Packaging Experience', 101),
(276, 2, 'journey_paragraph', 'richtext', 'With more than three decades of specialized manufacturing heritage, Prince Art Packages has developed deep engineering mastery across Printed Cartons, prescribing leaflets, roll labels, and anti-counterfeit packaging. Our journey from foundational offset printing to advanced dual-plant <a href=\"capabilities.php\" class=\"text-link\">pharmaceutical packaging manufacturing capabilities</a> reflects an enduring commitment to regulatory precision, continuous technical reinvestment, and zero-defect packaging integrity for healthcare leaders across the region.', 102),
(277, 2, 'trust_metric_val', 'text', '30+', 103),
(278, 2, 'trust_metric_lbl', 'text', 'Years of Experience', 104),
(279, 2, 'journey_stat_1_val', 'text', '500M+', 105),
(280, 2, 'journey_stat_1_lbl', 'text', 'Secondary Packaging Units Produced Annually', 106),
(281, 2, 'journey_stat_2_val', 'text', '100%', 107),
(282, 2, 'journey_stat_2_lbl', 'text', 'Audit-Ready Line Clearance & Traceability', 108),
(283, 2, 'journey_stat_3_val', 'text', '2 Plants', 109),
(284, 2, 'journey_stat_3_lbl', 'text', 'Dual Production Facilities in Korangi Creek', 110),
(285, 2, 'era_1_tag', 'text', 'ORIGINS', 111),
(286, 2, 'era_1_title', 'text', 'Foundations & Packaging Heritage', 112),
(287, 2, 'era_1_desc', 'text', 'Established over 30 years ago, focusing on industrial printing excellence, paperboard conversion, and uncompromising ink formulation standards.', 113),
(288, 2, 'era_2_tag', 'text', 'PHARMA PIVOT', 114),
(289, 2, 'era_2_title', 'text', 'Pharmaceutical Specialization', 115),
(290, 2, 'era_2_desc', 'text', 'Pivoted operations 100% towards regulated healthcare packaging, implementing cGMP segregation, line clearance protocols, and micro-folding technologies.', 116),
(291, 2, 'era_3_tag', 'text', 'EXPANSION', 117),
(292, 2, 'era_3_title', 'text', 'Dual Plant Infrastructure', 118),
(293, 2, 'era_3_desc', 'text', 'Expanded into two specialized production units in Korangi Creek Industrial Park, Karachi, scaling multi-color offset lines and automated gluing machinery.', 119),
(294, 2, 'era_4_tag', 'text', 'INNOVATION & AUDIT', 120),
(295, 2, 'era_4_title', 'text', 'Global Accreditations & Security', 121),
(296, 2, 'era_4_desc', 'text', 'Secured ISO 9001:2015 and FSC certifications; engineered proprietary ColdSeal blister wallets and 3D-Engravix™ optical anti-counterfeit cartons.', 122),
(297, 2, 'qc_sec_subtitle', 'text', 'Quality & Compliance', 130),
(298, 2, 'qc_sec_title', 'text', 'Quality and Compliance at the Core of Our Operations', 131),
(299, 2, 'qc_sec_intro', 'richtext', 'Pharmaceutical packaging demands zero error tolerance. We place <a href=\"quality.php\" class=\"text-link\">quality and compliance</a> at the core of our operations, providing procurement leaders, QA managers, and regulatory auditors with absolute confidence through internationally verified certifications, strict cGMP line clearance, and in-house laboratory testing.', 132),
(300, 2, 'qc_cgmp_title', 'text', 'cGMP Compliance', 133),
(301, 2, 'qc_cgmp_desc', 'text', 'Strict line clearance protocols between production batches, air-controlled production bays, segregated raw material staging, and complete operator hygiene controls to eliminate cross-contamination and packaging mix-ups.', 134),
(302, 2, 'qc_iso_title', 'text', 'ISO 9001:2015 Certification', 135),
(303, 2, 'qc_iso_desc', 'text', 'Certified Quality Management System governing our entire manufacturing process from virgin paperboard procurement to precision offset printing, die-cutting, inspection, and customer delivery.', 136),
(304, 2, 'qc_iso_no', 'text', 'KQ.2025.5393', 137),
(305, 2, 'qc_iso_body', 'text', 'ASCERT Certification (MSCB-223)', 138),
(306, 2, 'qc_fsc_title', 'text', 'FSC Chain of Custody', 139),
(307, 2, 'qc_fsc_desc', 'text', 'FSC certified responsible raw material sourcing guaranteeing sustainable, traceable forest paperboard for regulated multinational pharmaceutical secondary packaging.', 140),
(308, 2, 'qc_fsc_no', 'text', 'RR-COC-003348', 141),
(309, 2, 'qc_fsc_lic', 'text', 'FSC-C222205 (Std: 40-004)', 142),
(310, 2, 'qc_who_title', 'text', 'WHO-GMP Alignment', 143),
(311, 2, 'qc_who_desc', 'text', 'Manufacturing practices strictly aligned with World Health Organization guidelines for pharmaceutical secondary packaging suppliers, ensuring audit compliance for export formulations.', 144),
(312, 2, 'qc_lab_title', 'text', 'Quality Control Systems & In-House Testing Laboratory (OurLAB)', 145),
(313, 2, 'qc_lab_desc', 'text', 'Our in-house QC laboratory tests every material batch prior to printing and post-converting using calibrated optical and mechanical instruments.', 146),
(314, 2, 'diff_sec_subtitle', 'text', 'What Makes Us Different', 150),
(315, 2, 'diff_sec_title', 'text', 'Why Choose Prince Art Packages', 151),
(316, 2, 'diff_sec_intro', 'text', 'Delivering audit-ready secondary packaging engineered to prevent line stoppages, artwork mix-ups, and compliance vulnerabilities through focused manufacturing precision.', 152),
(317, 2, 'usp_1_title', 'text', 'Pharmaceutical Focus', 153),
(318, 2, 'usp_1_text', 'text', 'Specialized knowledge of pharmaceutical secondary packaging requirements.', 154),
(319, 2, 'usp_2_title', 'text', 'Manufacturing Expertise', 155),
(320, 2, 'usp_2_text', 'text', 'Integrated production capabilities for consistent output.', 156),
(321, 2, 'usp_3_title', 'text', 'Quality Focus', 157),
(322, 2, 'usp_3_text', 'text', 'Structured quality controls throughout production.', 158),
(323, 2, 'usp_4_title', 'text', 'Compliance', 159),
(324, 2, 'usp_4_text', 'text', 'Manufacturing processes designed around applicable pharmaceutical requirements.', 160),
(325, 2, 'usp_5_title', 'text', 'Security & Innovation', 161),
(326, 2, 'usp_5_text', 'richtext', 'Advanced <a href=\"innovation.php\" class=\"text-link\">anti-counterfeit packaging solutions</a> for product and brand protection.', 162),
(327, 2, 'usp_6_title', 'text', 'Customer-Focused Solutions', 163),
(328, 2, 'usp_6_text', 'text', 'Packaging developed around individual product and production requirements.', 164),
(329, 2, 'faq_subtitle', 'text', 'Frequently Asked Questions', 170),
(330, 2, 'faq_title', 'text', 'Frequently Asked Questions', 171),
(331, 2, 'faq_intro', 'text', 'Explore clear answers to common buyer and compliance questions regarding our pharmaceutical secondary packaging manufacturing, cGMP facilities, certifications, and quotation process.', 172),
(332, 2, 'faq_1_q', 'text', 'What does Prince Art Packages manufacture?', 173),
(333, 2, 'faq_1_a', 'text', 'Prince Art Packages specializes exclusively in pharmaceutical secondary packaging. We manufacture precision-printed folding paperboard cartons, prescribing information leaflets (PIL), multi-folded outserts, self-adhesive roll labels, ColdSeal blister wallets, honeycomb partitions, and proprietary 3D-Engravix™ optical anti-counterfeit security packaging.', 174),
(334, 2, 'faq_2_q', 'text', 'What is pharmaceutical secondary packaging?', 175),
(335, 2, 'faq_2_a', 'text', 'Pharmaceutical secondary packaging refers to the exterior packaging components—such as Printed Cartons, patient instruction leaflets, overwrap wallets, and container labels—that enclose, protect, and present the primary packaging (blisters, bottles, ampoules, vials). While primary packaging directly touches the medication, secondary packaging is vital for patient compliance, dosage tracking, light protection, tamper evidence, track-and-trace serialization, and meeting strict health authority labeling regulations.', 176),
(336, 2, 'faq_3_q', 'text', 'How long has Prince Art Packages been in the packaging industry?', 177),
(337, 2, 'faq_3_a', 'text', 'Prince Art Packages has been serving the packaging industry for more than 40 years. Founded originally as Prince Art Press, our company has built four decades of continuous manufacturing craftsmanship, evolving into a modernized, cGMP-compliant enterprise trusted by leading multinational and local pharmaceutical companies.', 178),
(338, 2, 'faq_4_q', 'text', 'Where is Prince Art Packages located?', 179),
(339, 2, 'faq_4_a', 'text', 'Our corporate headquarters and dual manufacturing facilities are strategically located in Karachi, Pakistan, within the prestigious Korangi Creek Industrial Park (KCIP). We operate two dedicated plants: Unit 1 at Sector 38 (KCIP) and Unit 2 on Main Korangi Creek Road, ensuring robust production redundancy and supply chain reliability.', 180),
(340, 2, 'faq_5_q', 'text', 'What pharmaceutical packaging products do you manufacture?', 181),
(341, 2, 'faq_5_a', 'text', 'Our core product lines include: (1) Paperboard Printed Cartons engineered for high-speed automated cartoning machines; (2) Prescribing Information Inserts & Outserts printed on 27gsm to 60gsm pharma-grade paper; (3) Self-Adhesive Container Labels with 2D DataMatrix barcode serialization; (4) ColdSeal Blister Wallets for heat-sensitive medicines; and (5) 3D-Engravix™ optical anti-counterfeit packaging.', 182),
(342, 2, 'faq_6_q', 'text', 'Are your manufacturing facilities cGMP compliant?', 183),
(343, 2, 'faq_6_a', 'text', 'Yes. Our production floors, line clearance procedures, and material handling workflows strictly adhere to Current Good Manufacturing Practice (cGMP) and WHO-GMP standards. We implement documented line clearances before and after every production run, positive air pressure zones, segregated staging areas, and full digital batch records to prevent cross-contamination and packaging mix-ups.', 184),
(344, 2, 'faq_7_q', 'text', 'What certifications does Prince Art Packages have?', 185),
(345, 2, 'faq_7_a', 'text', 'Prince Art Packages holds verified international accreditations including ISO 9001:2015 Quality Management System Certification (Certificate No. KQ.2025.5393 by ASCERT) and FSC Chain of Custody Certification (Certificate No. RR-COC-003348 / License Code FSC-C222205). Our facilities are fully audited and aligned with cGMP and WHO-GMP quality requirements.', 186),
(346, 2, 'faq_8_q', 'text', 'Do you manufacture customized pharmaceutical packaging?', 187),
(347, 2, 'faq_8_a', 'text', 'Yes, absolutely. We engineer customized secondary packaging tailored to client bottle, vial, blister, or medical device dimensions. Our in-house structural design team develops custom die-lines, security carton tucks, calendarized pill-folder formats, and bespoke protective partitions, supported by physical mock-ups and automated line testing prior to full-scale production.', 188),
(348, 2, 'faq_9_q', 'text', 'Do you provide anti-counterfeit packaging solutions?', 189),
(349, 2, 'faq_9_a', 'text', 'Yes. To safeguard pharmaceutical brands and patient health from counterfeit drugs, we provide proprietary 3D-Engravix™ micro-optical packaging features, tamper-evident destructive fiber tear seals, serialized 2D DataMatrix barcodes, guilloche security patterns, and specialized luminescent security inks that enable instant visual authentication.', 190),
(350, 2, 'faq_10_q', 'text', 'How can I request a quotation?', 191),
(351, 2, 'faq_10_a', 'richtext', 'You can easily <a href=\"contact.php\" class=\"text-link\">request a pharmaceutical packaging quote</a> by submitting our online RFQ form on the Contact page, emailing your technical specifications and dielines directly to info@princeartpackages.com, or calling our technical sales desk at (021) 35123281. Our packaging engineers typically evaluate specifications and deliver a formal quotation within 24 hours.', 192),
(357, 5, 'hero_subtitle', 'text', 'Contact Us', 5),
(358, 5, 'hero_title', 'text', 'Contact Prince Art Packages', 6),
(359, 5, 'hero_copy', 'text', 'Have a question about our pharmaceutical packaging products, manufacturing capabilities or packaging solutions? Get in touch with our team.', 7),
(360, 5, 'map_sec_subtitle', 'text', 'Our Location', 120),
(361, 5, 'map_sec_title', 'text', 'Our Location', 121),
(362, 5, 'map_sec_intro', 'text', 'Visit our dual pharmaceutical secondary packaging manufacturing facilities in Korangi Creek Industrial Park, Karachi. We welcome prospective clients, technical auditors, and procurement teams for scheduled facility audits.', 122),
(363, 5, 'map_embed_url', 'text', 'https://maps.google.com/maps?q=Korangi+Creek+Industrial+Park,+Karachi,+Pakistan&t=&z=15&ie=UTF8&iwloc=&output=embed', 123),
(364, 5, 'business_hours', 'text', '24 Hours', 115),
(365, 1, 'trust_5_title', 'text', 'WHO-GMP Compliant', 56),
(366, 1, 'trust_5_text', 'text', 'Manufacturing Standards', 58),
(367, 1, 'values_subtitle', 'text', 'Supporting Value Points', 66),
(368, 1, 'values_title', 'text', 'Engineered for Compliance & Pharmaceutical Precision', 67),
(369, 1, 'values_intro', 'text', 'As a dedicated pharmaceutical secondary packaging partner, Prince Art Packages operates under strict cGMP and ISO 9001:2015 standards across two state-of-the-art facilities in Korangi Creek Industrial Park, Karachi. We deliver audited packaging integrity designed to meet rigorous global regulatory audits.', 68),
(370, 1, 'value_1_title', 'text', 'Pharmaceutical Expertise', 69),
(371, 1, 'value_1_text', 'text', 'Specialized secondary packaging solutions for pharmaceutical products.', 70),
(372, 1, 'value_2_title', 'text', 'Compliance Focused', 71),
(373, 1, 'value_2_text', 'text', 'Packaging manufactured with quality and regulatory requirements in mind.', 72),
(374, 1, 'value_3_title', 'text', 'Precision Manufacturing', 73),
(375, 1, 'value_3_text', 'text', 'Controlled production processes for consistent packaging quality.', 74),
(376, 1, 'value_4_title', 'text', 'Custom Solutions', 75),
(377, 1, 'value_4_text', 'text', 'Packaging engineered according to product and customer requirements.', 76),
(378, 1, 'feat_1_image', 'image', 'assets/images/prod_cartons.jpg', 91),
(379, 1, 'feat_2_image', 'image', 'assets/images/prod_leaflets.jpg', 101),
(380, 1, 'feat_3_image', 'image', 'assets/images/prod_labels.jpg', 111),
(381, 1, 'feat_4_title', 'text', 'Tamper-Evident Packaging', 112),
(382, 1, 'feat_4_text', 'text', 'Security-focused packaging and tamper-evident solutions designed to help protect pharmaceutical products.', 113),
(383, 1, 'feat_4_image', 'image', 'assets/images/prod_tamper_labels.jpg', 114),
(384, 1, 'feat_5_title', 'text', 'ColdSeal Blister Wallets', 115),
(385, 1, 'feat_5_text', 'text', 'Secure, cold-seal packaging designed to protect pharmaceutical products with reliable sealing and easy handling.', 116),
(386, 1, 'feat_5_image', 'image', 'assets/images/coldseal.jpg', 117),
(387, 1, 'feat_6_title', 'text', 'Anti-Counterfeit Packaging', 118),
(388, 1, 'feat_6_text', 'text', 'Security-focused packaging solutions designed to help protect pharmaceutical products from counterfeiting and tampering.', 119),
(389, 1, 'feat_6_image', 'image', 'assets/images/engravix.jpg', 120),
(390, 1, 'why_subtitle', 'text', 'WHY CHOOSE PRINCE ART PACKAGES', 121),
(391, 1, 'why_title', 'text', 'Why Pharmaceutical Manufacturers Choose Prince Art Packages', 122),
(392, 1, 'why_intro', 'text', 'Delivering audit-ready secondary packaging backed by decades of specialized manufacturing expertise, advanced multi-color offset printing, strict line clearance protocols, and end-to-end quality assurance.', 123),
(393, 1, 'why_1_title', 'text', 'Pharmaceutical Packaging Expertise', 124),
(394, 1, 'why_1_text', 'text', 'Specialized experience in pharmaceutical secondary packaging.', 125),
(395, 1, 'why_2_title', 'text', 'Compliance-Focused Manufacturing', 126),
(396, 1, 'why_2_text', 'text', 'Processes aligned with pharmaceutical quality and compliance requirements.', 127),
(397, 1, 'why_3_title', 'text', 'Advanced Printing & Finishing', 128),
(398, 1, 'why_3_text', 'text', 'High-quality printing and finishing capabilities for pharmaceutical packaging.', 129),
(399, 1, 'why_4_title', 'text', 'Security & Anti-Counterfeit Solutions', 130),
(400, 1, 'why_4_text', 'text', 'Packaging technologies designed to improve product security and brand protection.', 131),
(401, 1, 'why_5_title', 'text', 'Quality Control', 132),
(402, 1, 'why_5_text', 'text', 'Controlled quality processes throughout manufacturing.', 133),
(403, 1, 'why_6_title', 'text', 'Customized Packaging', 134),
(404, 1, 'why_6_text', 'text', 'Solutions developed according to customer packaging requirements.', 135),
(405, 1, 'ind_sec_subtitle', 'text', 'INDUSTRIES WE SERVE', 136),
(406, 1, 'ind_sec_title', 'text', 'Packaging Solutions for Regulated Industries', 137),
(407, 1, 'ind_sec_intro', 'text', 'Specialized secondary packaging manufacturing tailored for regulated formulation plants.', 138),
(408, 1, 'ind_1_title', 'text', 'Pharmaceutical', 139),
(409, 1, 'ind_1_text', 'text', 'Prescription solid orals, liquids, parenterals, and cGMP regulated formulations.', 140),
(410, 1, 'ind_1_pkg', 'text', 'Printed Cartons & Leaflets', 141),
(411, 1, 'ind_2_title', 'text', 'Healthcare', 142),
(412, 1, 'ind_2_text', 'text', 'Hospital supplies, diagnostic kits, and patient-care secondary packaging.', 143),
(413, 1, 'ind_2_pkg', 'text', 'Barrier Cartons & Kit Boxes', 144),
(414, 1, 'ind_3_title', 'text', 'Medical', 145),
(415, 1, 'ind_3_text', 'text', 'Sterile surgical disposables, diagnostic reagents, and device packaging.', 146),
(416, 1, 'ind_3_pkg', 'text', 'Cold-Chain Wallets & Inserts', 147),
(417, 1, 'ind_4_title', 'text', 'Consumer Healthcare / OTC', 148),
(418, 1, 'ind_4_text', 'text', 'OTC medicines, vitamins, supplements, and wellness formulations.', 149),
(419, 1, 'ind_4_pkg', 'text', 'High-Gloss Boxes & Labels', 150),
(420, 1, 'ind_5_title', 'text', 'Other Regulated Products', 151),
(421, 1, 'ind_5_text', 'text', 'Cosmeceuticals, chemicals, and veterinary health products.', 152),
(422, 1, 'ind_5_pkg', 'text', 'Tamper Seals & Serialized Cartons', 153),
(423, 1, 'quality_sec_subtitle', 'text', 'QUALITY & COMPLIANCE', 154),
(424, 1, 'quality_sec_title', 'text', 'Quality & Compliance at Every Stage', 155),
(425, 1, 'quality_sec_intro', 'text', 'Verified international quality certifications, strict cGMP controls, and in-house laboratory testing ensuring audit-ready packaging.', 156),
(426, 1, 'qual_cert_1_title', 'text', 'ISO 9001:2015', 157),
(427, 1, 'qual_cert_1_sub', 'text', 'Certified QMS System', 158),
(428, 1, 'qual_cert_2_title', 'text', 'cGMP Compliance', 159),
(429, 1, 'qual_cert_2_sub', 'text', 'Line Clearance & Hygiene', 160),
(430, 1, 'qual_cert_3_title', 'text', 'WHO-GMP Standards', 161),
(431, 1, 'qual_cert_3_sub', 'text', 'Manufacturing Assurance', 162),
(432, 1, 'qual_cert_4_title', 'text', 'FSC Chain of Custody', 163),
(433, 1, 'qual_cert_4_sub', 'text', 'FSC-STD-40-004 Certified', 164),
(434, 1, 'qual_pill_1_title', 'text', 'Quality Control', 165),
(435, 1, 'qual_pill_1_text', 'text', 'In-house OurLAB testing: spectrophotometer color consistency, Pantone shade formulation, and ink-rub resistance.', 166),
(436, 1, 'qual_pill_2_title', 'text', 'Manufacturing Controls', 167),
(437, 1, 'qual_pill_2_text', 'text', 'Strict line clearance, air-controlled production floors, and dual-plant segregation to prevent artwork mix-ups.', 168),
(438, 1, 'qual_pill_3_title', 'text', 'Inspection & Traceability', 169),
(439, 1, 'qual_pill_3_text', 'text', 'Automated optical camera inspection, 2D serialization verification, and comprehensive batch retention archives.', 170),
(440, 1, 'social_sec_subtitle', 'text', 'CLIENT TRUST & SOCIAL PROOF', 171),
(441, 1, 'social_sec_title', 'text', 'Trusted by Pharmaceutical & Healthcare Companies', 172),
(442, 1, 'social_sec_intro', 'text', 'Delivering audit-verified secondary packaging excellence, zero-defect delivery track records, and trusted partnerships across leading formulation plants.', 173),
(443, 1, 'stat_1_val', 'text', '40+', 174),
(444, 1, 'stat_1_lbl', 'text', 'Years of Heritage', 175),
(445, 1, 'stat_2_val', 'text', '2 Plants', 176),
(446, 1, 'stat_2_lbl', 'text', 'Korangi Creek, Karachi', 177),
(447, 1, 'stat_3_val', 'text', '150M+', 178),
(448, 1, 'stat_3_lbl', 'text', 'Annual Units Delivered', 179),
(449, 1, 'stat_4_val', 'text', '99.98%', 180),
(450, 1, 'stat_4_lbl', 'text', 'Zero-Defect Standard', 181),
(451, 1, 'testi_1_quote', 'text', 'Prince Art Packages has consistently met our stringent QA line clearance standards. Their Printed Cartons run seamlessly on our high-speed cartoning lines with zero jamming.', 182),
(452, 1, 'testi_1_name', 'text', 'Dr. Tariq Mahmood', 183),
(453, 1, 'testi_1_desig', 'text', 'Head of Supply Chain & QA', 184),
(454, 1, 'testi_1_company', 'text', 'Leading National Pharmaceutical Manufacturer', 185),
(455, 1, 'testi_2_quote', 'text', 'Their miniature outsert leaflets and 27gsm inserts passed all automated barcode mix-up inspections. The dedication to compliance and delivery accuracy is unmatched.', 186),
(456, 1, 'testi_2_name', 'text', 'Asif R. Siddiqui', 187),
(457, 1, 'testi_2_desig', 'text', 'Director of Operations & Procurement', 188),
(458, 1, 'testi_2_company', 'text', 'Healthcare & OTC Formulations Ltd.', 189),
(459, 1, 'testi_3_quote', 'text', 'The dual-manufacturing setup in Korangi Creek gives our supply chain total peace of mind. Their technical team helped re-engineer our carton grain direction to eliminate waste.', 190),
(460, 1, 'testi_3_name', 'text', 'Farhan A. Khan', 191),
(461, 1, 'testi_3_desig', 'text', 'Production & Packaging Manager', 192),
(462, 1, 'testi_3_company', 'text', 'Multinational Healthcare Group', 193),
(463, 1, 'quote_sec_subtitle', 'text', 'QUICK RFQ & INQUIRY', 194),
(464, 1, 'quote_sec_title', 'text', 'Request a Packaging Quote', 195),
(465, 1, 'quote_sec_lead', 'text', 'Submit your pharmaceutical packaging requirements. Our technical sales and engineering team will evaluate your die-lines and provide an audit-ready commercial quotation within 24 business hours.', 196),
(466, 1, 'quote_benefit_1_title', 'text', '24-Hour Quotation Turnaround', 197),
(467, 1, 'quote_benefit_1_sub', 'text', 'Fast response with precise cost breakdowns and minimum order volumes.', 198),
(468, 1, 'quote_benefit_2_title', 'text', 'cGMP & WHO-GMP Compliant', 199),
(469, 1, 'quote_benefit_2_sub', 'text', 'Complete QA documentation, COA certificates, and plant audit support.', 200),
(470, 1, 'quote_benefit_3_title', 'text', 'Die-lines & Physical Samples', 201),
(471, 1, 'quote_benefit_3_sub', 'text', 'Sample packs, carton structural mock-ups, and folding outsert templates.', 202),
(472, 1, 'quote_cta_label', 'text', 'How to Contact us', 203),
(473, 1, 'faq_sec_subtitle', 'text', 'FREQUENTLY ASKED QUESTIONS', 204),
(474, 1, 'faq_sec_title', 'text', 'Frequently Asked Questions', 195),
(475, 1, 'faq_sec_intro', 'text', 'Essential answers regarding our pharmaceutical secondary packaging capabilities, compliance certifications, custom specifications, and ordering process.', 196),
(476, 1, 'faq_1_q', 'text', 'What pharmaceutical packaging products does Prince Art Packages manufacture?', 197),
(477, 1, 'faq_1_a', 'text', 'We manufacture specialized secondary packaging including paperboard Printed Cartons (reverse tuck, crash lock), ultra-thin 27gsm–60gsm patient prescribing information leaflets, miniature multi-folded outserts, self-adhesive roll labels, tamper-evident packaging, and ColdSeal blister wallets.', 198),
(478, 1, 'faq_2_q', 'text', 'Does Prince Art Packages manufacture custom pharmaceutical cartons?', 199),
(479, 1, 'faq_2_a', 'text', 'Yes. We engineer bespoke paperboard cartons customized to your product dimensions (blister packs, vials, bottles, ampoules) with custom grammage (230gsm–400gsm), high-precision die-cutting, embossing, Braille text, and specialty barrier finishes.', 200),
(480, 1, 'faq_3_q', 'text', 'Are your manufacturing facilities cGMP compliant?', 201),
(481, 1, 'faq_3_a', 'text', 'Yes. Both Unit 1 and Unit 2 in Korangi Creek Industrial Park operate under strict cGMP protocols, featuring segregated production lines, physical line clearance procedures, positive air pressure, and zero cross-contamination safeguards.', 202),
(482, 1, 'faq_4_q', 'text', 'What certifications does Prince Art Packages have?', 203),
(483, 1, 'faq_4_a', 'text', 'We hold ISO 9001:2015 Quality Management System Certification (Cert No: KQ.2025.5393) and FSC Chain of Custody Certification (FSC-C222205 / FSC-STD-40-004), fully aligned with WHO-GMP manufacturing and auditing standards.', 204),
(484, 1, 'faq_5_q', 'text', 'Do you manufacture pharmaceutical leaflets and inserts?', 205),
(485, 1, 'faq_5_a', 'text', 'Yes. We print ultra-thin 27gsm to 60gsm prescribing information inserts and miniature outserts on high-speed specialized folding equipment equipped with 100% electronic optical scanning to prevent line mix-ups.', 206),
(486, 1, 'faq_6_q', 'text', 'Do you manufacture printed pharmaceutical labels?', 207),
(487, 1, 'faq_6_a', 'text', 'Yes. We produce high-density self-adhesive roll labels for ampoules, vials, and bottles, printed on pharma-grade substrates with durable adhesives, 2D DataMatrix serialization, and scratch-resistant varnishes.', 208),
(488, 1, 'faq_7_q', 'text', 'Do you provide tamper-evident packaging?', 209),
(489, 1, 'faq_7_a', 'text', 'Yes. We engineer integrated tamper-evident cartons (perforated tear strips, locking security tucks) and destructible tamper-evident security labels that deliver immediate visual evidence of tampering.', 210),
(490, 1, 'faq_8_q', 'text', 'Do you offer anti-counterfeit pharmaceutical packaging?', 211),
(491, 1, 'faq_8_a', 'text', 'Yes. We offer proprietary optical security solutions including our 3D-Engravix™ security feature, covert micro-text, serialized 2D barcodes, guilloche patterns, and security inks to protect pharmaceutical brands from counterfeiting.', 212),
(492, 1, 'faq_9_q', 'text', 'What information is required to request a quotation?', 213),
(493, 1, 'faq_9_a', 'text', 'To receive an accurate quotation, please provide the packaging format (carton, leaflet, label), dimensions (L ├ù W ├ù H), paperboard/paper GSM, color specifications (CMYK/Pantone), special finishing requirements, and estimated order quantities.', 214),
(494, 1, 'faq_10_q', 'text', 'Where is Prince Art Packages located?', 215),
(495, 1, 'faq_10_a', 'text', 'Our corporate offices and two advanced production plants are located at ST-1, Sector 38 and Opposite Masco, Main Korangi Creek Road, Korangi Creek Industrial Park, Karachi, Pakistan.', 216),
(496, 1, 'faq_11_q', 'text', 'Do you supply pharmaceutical packaging to international markets?', 217),
(497, 1, 'faq_11_a', 'text', 'Yes. In addition to supplying leading pharmaceutical formulation plants across Pakistan, we export audit-compliant secondary packaging to regulated healthcare clients in international markets.', 218),
(498, 6, 'hero_eyebrow', 'text', 'PHARMACEUTICAL SECONDARY PACKAGING CATALOG', 5),
(499, 6, 'hero_title', 'text', 'Engineered Secondary Packaging Solutions for Regulated Pharma', 6),
(500, 6, 'hero_intro', 'text', 'High-precision Printed Cartons, prescribing leaflets, self-adhesive roll labels, and protective partitions manufactured under ISO 9001:2015 and cGMP guidelines.', 7),
(501, 6, 'sec_subtitle', 'text', 'MANUFACTURING PRODUCT RANGE', 10),
(502, 6, 'sec_h2_title', 'text', 'Comprehensive Pharmaceutical Secondary Packaging Portfolio', 20),
(503, 6, 'sec_h2_intro', 'text', 'Prince Art Packages manufactures a specialized range of secondary packaging tailored for pharmaceutical formulation plants, OTC healthcare brands, and medical device manufacturers. Every packaging format is precision-engineered for seamless operation on high-speed automated cartoning lines, blister sealers, and serialization barcode vision systems — ensuring zero defect rates, batch traceability, and full regulatory compliance.', 30),
(504, 8, 'hero_eyebrow', 'text', 'REGULATORY ASSURANCE & AUDIT COMPLIANCE', 5),
(505, 8, 'hero_title', 'text', 'Quality & Compliance at the Core of Our Operations', 6),
(506, 8, 'hero_intro', 'text', 'Stringent cGMP protocols, ISO 9001:2015 certification, and FSC Chain of Custody standards ensuring zero-defect packaging for regulated healthcare markets.', 7),
(507, 8, 'sec_subtitle', 'text', 'CERTIFICATIONS & LABORATORY ASSURANCE', 10),
(508, 8, 'sec_h2_title', 'text', 'Certified Quality Management & In-House Laboratory Control', 20);
INSERT INTO `content_blocks` (`id`, `page_id`, `block_key`, `block_type`, `content`, `sort_order`) VALUES
(509, 8, 'sec_h2_intro', 'text', 'Pharmaceutical secondary packaging requires absolute precision, strict line clearance, and zero tolerance for artwork mix-ups. At Prince Art Packages, our manufacturing operations are governed by comprehensive Standard Operating Procedures (SOPs), validated cGMP segregation, spectrophotometric delta-E color controls, and accredited ISO 9001:2015 and FSC certifications. Our dedicated in-house Quality Control Laboratory (OurLAB) verifies substrate caliper, ink rub-resistance, barcode readability, and moisture resistance across every production run.', 30),
(510, 4, 'hero_eyebrow', 'text', 'PROPRIETARY PACKAGING TECHNOLOGIES', 5),
(511, 4, 'hero_title', 'text', 'Advanced Packaging Innovations & Anti-Counterfeiting Security', 6),
(512, 4, 'hero_intro', 'text', 'Pioneering eco-friendly ColdSeal blister wallets and proprietary 3D-Engravix™ optical security structures for pharmaceutical patient safety and brand authentication.', 7),
(513, 4, 'sec_subtitle', 'text', 'INNOVATION & BRAND PROTECTION', 10),
(514, 4, 'sec_h2_title', 'text', 'Next-Generation Packaging Engineering for Patient Safety', 20),
(515, 4, 'sec_h2_intro', 'text', 'As pharmaceutical markets face rising counterfeit threats and increasing environmental sustainability requirements, Prince Art Packages invests heavily in proprietary packaging engineering. From heat-free ColdSeal Blister Wallets that preserve temperature-sensitive pharmaceuticals while reducing plastic usage by up to 50%, to our patented 3D-Engravix™ micro-structured optical security cartons that provide instant ambient-light authentication without requiring electronic scanners, our innovations deliver robust supply chain integrity.', 30),
(516, 11, 'hero_eyebrow', 'text', 'TECHNICAL INSIGHTS & REGULATORY UPDATES', 5),
(517, 11, 'hero_title', 'text', 'Pharmaceutical Packaging Insights & Technical Knowledge', 6),
(518, 11, 'hero_intro', 'text', 'Expert analysis, compliance guides, material selection insights, and engineering updates from Prince Art Packages technical desk.', 7),
(519, 11, 'sec_subtitle', 'text', 'KNOWLEDGE & INDUSTRY ARTICLES', 10),
(520, 11, 'sec_h2_title', 'text', 'Latest Technical Articles & Industry Guidelines', 20),
(521, 11, 'sec_h2_intro', 'text', 'Stay informed on regulatory changes, pharmaceutical secondary packaging best practices, anti-counterfeit advancements, and sustainable packaging materials. Authored by our packaging engineers and quality assurance specialists, our publications provide practical technical insights for pharmaceutical production managers, regulatory affairs leads, and procurement teams.', 30),
(522, 9, 'hero_eyebrow', 'text', 'CLIENTS & REGULATED INDUSTRIES', 5),
(523, 9, 'hero_title', 'text', 'Trusted by Leading Healthcare Brands & Regulated Industries', 6),
(524, 9, 'hero_intro', 'text', 'Delivering precision-engineered, cGMP-compliant folding cartons, patient information leaflets, and security packaging to premier multinational and domestic pharmaceutical manufacturers.', 7),
(525, 9, 'sec_subtitle', 'text', 'TARGET SECTORS & FORMULATION TYPES', 10),
(526, 9, 'sec_h2_title', 'text', 'Purpose-Built Packaging for Diverse Healthcare Demands', 20),
(527, 9, 'sec_h2_intro', 'text', 'Every healthcare sector possesses distinct regulatory standards, shelf-life conditions, and machine packing requirements. Prince Art Packages provides purpose-engineered paperboard packaging, patient information leaflets, and security labels adapted to the specific operational constraints of pharmaceutical tablet/capsule blister packing, liquid syrup bottling, ampoule/vial cartoning, and cold-chain biologics storage.', 30),
(528, 14, 'hero_eyebrow', 'text', 'PROVEN MANUFACTURING RESULTS', 5),
(529, 14, 'hero_title', 'text', 'Proven Manufacturing Results & Audit Performance Metrics', 6),
(530, 14, 'hero_intro', 'text', 'Discover how our precision packaging engineering delivers 99.98% defect-free output, zero cartoning line jams, and 100% regulatory audit compliance.', 7),
(531, 14, 'sec_subtitle', 'text', 'AUDIT PERFORMANCE & CLIENT METRICS', 10),
(532, 14, 'sec_h2_title', 'text', 'Real-World Engineering Solutions & Zero-Defect Delivery', 20),
(533, 14, 'sec_h2_intro', 'text', 'Modern pharmaceutical packaging requires strict adherence to technical tolerances and rigorous cGMP line clearance. Explore how Prince Art Packages collaborates with leading pharmaceutical manufacturers to solve high-speed cartoning line jams, eliminate leaflet mix-ups with automated sensor vision systems, and pass comprehensive multinational quality audits.', 30),
(534, 2, 'pillar_7_title', 'text', 'Dedicated Technical Team', 140),
(535, 2, 'pillar_7_desc', 'text', 'Staffed by experienced prepress designers, print production technologists, quality assurance auditors, and packaging engineers dedicated to meeting client specifications.', 145),
(536, 2, 'pillar_8_title', 'text', 'Customer-Centric Partnership', 150),
(537, 2, 'pillar_8_desc', 'text', 'We provide collaborative packaging design assistance, pilot batch sampling, rapid turnaround times, and flexible production scheduling to support our clients commercial launches.', 155),
(538, 6, 'faq_subtitle', 'text', 'Frequently Asked Questions', 200),
(539, 6, 'faq_title', 'text', 'Product & Manufacturing FAQs', 205),
(540, 6, 'faq_intro', 'text', 'Common technical questions regarding our pharmaceutical secondary packaging specifications, substrates, customization capabilities, machine compatibility, and minimum order requirements.', 210),
(541, 6, 'faq_1_q', 'text', 'What pharmaceutical secondary packaging products does Prince Art Packages manufacture?', 220),
(542, 6, 'faq_1_a', '', 'We manufacture a specialized range of regulated secondary packaging including high-precision Printed Cartons (RTE, STE, auto-lock crash bottom), Leaf-Inserts (prescribing leaflets and miniature outserts down to 27 GSM), self-adhesive Printed Labels, Honeycomb Separators for glass ampoules and vials, Dose-Adherence Pill-Folders, Tamper-Evident Cartons & Security Seals (EN 16679 compliant), 3D-Engravix™ Optical Anti-Counterfeit Cartons, and eco-friendly ColdSeal Blister Wallets.', 225),
(543, 6, 'faq_2_q', 'text', 'Can you customize carton dimensions, dielines, and board calipers for our specific packaging machines?', 230),
(544, 6, 'faq_2_a', '', 'Yes, absolutely. Our in-house structural design desk develops bespoke CAD dielines, electronic PDF proofs, and physical unprinted or printed sample mock-ups tailored to your exact primary container dimensions and automated cartoning lines (such as Bosch, Uhlmann, IMA, Marchesini, and Romaco).', 235),
(545, 6, 'faq_3_q', 'text', 'What paperboard substrates and grammages are available for Printed Cartons?', 240),
(546, 6, 'faq_3_a', '', 'We work with certified virgin Folding Box Board (FBB / GC1 and GC2), Solid Bleached Sulfate (SBS), and pharma-grade duplex boxboards ranging from 230 GSM to 450 GSM (thickness: 350 to 650 microns). All raw materials are sourced from FSC-certified and food/pharma-approved global mills.', 245),
(547, 6, 'faq_4_q', 'text', 'How do you prevent product mix-ups on high-density Leaf-Inserts and miniature outserts?', 250),
(548, 6, 'faq_4_a', '', 'Every leaflet folding line is equipped with 100% inline optical Pharma-Code and 2D barcode vision inspection scanners. Any unverified or mismatched leaflet is instantly rejected by high-speed pneumatic gates, ensuring zero mix-ups throughout production.', 255),
(549, 6, 'faq_5_q', 'text', 'Are your packaging cartons and labels compatible with serialization (2D DataMatrix) requirements?', 260),
(550, 6, 'faq_5_a', '', 'Yes. Our printed cartons and labels are formulated with high-contrast, non-smear aqueous top-coatings optimized for continuous inkjet (CIJ), thermal transfer (TTO), and inline laser serialization coding. Furthermore, our tamper-evident carton designs comply with EN 16679:2014 and EU Directive 2011/62/EU.', 265),
(551, 6, 'faq_6_q', 'text', 'Do you provide in-line Braille embossing on pharmaceutical cartons?', 265),
(552, 6, 'faq_6_a', '', 'Yes. We provide certified in-line Braille dot embossing conforming to the Marburg Medium standard (European Directive 2004/27/EC), with dot height and spacing verified via optical inspection gauges to guarantee legibility and disability compliance.', 270),
(553, 6, 'faq_7_q', 'text', 'What are your standard production lead times and minimum order quantities (MOQ)?', 275),
(554, 6, 'faq_7_a', '', 'Standard production lead times typically range from 7 to 14 business days after final artwork sign-off and batch clearance. We offer flexible MOQ tiers accommodating pilot formulation batches, clinical trial runs, and high-volume commercial production runs.', 280),
(555, 6, 'faq_8_q', 'text', 'How can our QA or procurement team request physical samples or a formal technical quotation?', 285),
(556, 6, 'faq_8_a', '', 'You can request physical sample kits, unprinted structural mock-ups, or a formal technical quotation directly through any product page on our website, or by contacting our Technical Sales Desk at (021) 35123281 / sales@princeartpackages.com.', 290),
(557, 8, 'commit_subtitle', 'text', 'PHARMACEUTICAL QUALITY COMMITMENT', 20),
(558, 8, 'commit_title', 'text', 'Uncompromising Quality Standards for Patient Safety', 25),
(559, 8, 'commit_intro', 'text', 'In pharmaceutical secondary packaging, quality is not merely an inspection checkpoint—it is the foundational pillar of patient safety and brand protection. Prince Art Packages operates under a total quality management philosophy where every printed carton, prescribing leaflet, and security label is engineered to prevent line stoppages, eliminate artwork mix-ups, and withstand rigorous regulatory audits.', 30),
(560, 8, 'commit_pillar_1_title', 'text', 'Zero Error Tolerance', 35),
(561, 8, 'commit_pillar_1_desc', 'text', 'Rigorous SOPs and continuous line monitoring ensure zero deviation from approved technical specifications.', 40),
(562, 8, 'commit_pillar_2_title', 'text', '100% Batch Traceability', 45),
(563, 8, 'commit_pillar_2_desc', 'text', 'Full end-to-end documentation from incoming raw paperboard reels to finished carton dispatch with assigned batch codes.', 50),
(564, 8, 'commit_pillar_3_title', 'text', 'Independent QA Oversight', 55),
(565, 8, 'commit_pillar_3_desc', 'text', 'Our Quality Assurance department operates with full autonomous stop-production authority across both manufacturing plants.', 60),
(566, 8, 'commit_pillar_4_title', 'text', 'Continuous Reinvestment', 65),
(567, 8, 'commit_pillar_4_desc', 'text', 'Ongoing capital investments in calibrated optical testing instruments, inline sensor inspection, and automated tooling.', 70),
(568, 8, 'cert_hub_subtitle', 'text', 'GLOBAL ACCREDITATIONS', 75),
(569, 8, 'cert_hub_title', 'text', 'Internationally Verified Certifications & Standards', 80),
(570, 8, 'cert_hub_intro', 'text', 'Our dual manufacturing facilities in Korangi Creek Industrial Park, Karachi, operate in full compliance with internationally recognized quality and environmental stewardship frameworks.', 85),
(571, 8, 'cgmp_subtitle', 'text', 'MANUFACTURING DISCIPLINE', 90),
(572, 8, 'cgmp_title', 'text', 'cGMP Compliance & Zero-Mixup Packaging Controls', 95),
(573, 8, 'cgmp_intro', 'text', 'Current Good Manufacturing Practices (cGMP) govern every step of our printing, folding, gluing, and converting workflows. Designed specifically for pharmaceutical clients, our facility protocols eliminate cross-contamination and ensure audit-ready consistency.', 100),
(574, 8, 'cgmp_1_title', 'text', 'Formal Line Clearance Protocols', 105),
(575, 8, 'cgmp_1_desc', 'text', 'Documented multi-point physical and digital line clearance before and after every production run to ensure no leftover material from previous batches.', 110),
(576, 8, 'cgmp_2_title', 'text', '100% Optical Barcode & Pharma-Code Verification', 115),
(577, 8, 'cgmp_2_desc', 'text', 'High-speed sensor cameras on folder-gluers and leaflet folding lines verify 100% of 2D DataMatrix and miniature barcodes with automated pneumatic rejection.', 120),
(578, 8, 'cgmp_3_title', 'text', 'Controlled Environmental Conditions', 125),
(579, 8, 'cgmp_3_desc', 'text', 'Temperature and humidity-regulated converting halls protect paperboard dimensional stability and prevent moisture warping.', 130),
(580, 8, 'cgmp_4_title', 'text', 'Complete Batch Production Records (BPR)', 135),
(581, 8, 'cgmp_4_desc', 'text', 'Every batch is accompanied by comprehensive Batch Manufacturing Records (BMR) detailing operators, machine parameters, ink lot numbers, and QC signatures.', 140),
(582, 8, 'iso_desc', 'text', 'Our certified Quality Management System enforces structured risk assessment, calibrated measurement tracking, supplier audits, and systematic root-cause corrective actions (CAPA).', 170),
(583, 8, 'fsc_desc', 'text', 'Guarantees that all virgin boxboards and lightweight leaflet papers are sourced from responsibly managed forests adhering to strict environmental, social, and economic sustainability standards.', 200),
(584, 8, 'mat_subtitle', 'text', 'RAW MATERIAL QUALITY ASSURANCE', 205),
(585, 8, 'mat_title', 'text', 'Incoming Material Inspection & Laboratory Testing (OurLAB)', 210),
(586, 8, 'mat_intro', 'text', 'Zero-defect packaging starts with flawless raw materials. Every incoming shipment of paperboard, inks, varnishes, foils, and adhesives undergoes rigorous quarantine and laboratory verification prior to release into production.', 215),
(587, 8, 'mat_1_title', 'text', 'GSM & Caliper Micrometer Verification', 220),
(588, 8, 'mat_1_desc', 'text', 'Digital micrometer gauges and precision analytical balances verify paperboard thickness (microns) and substance (GSM) within ┬▒2% tolerances.', 225),
(589, 8, 'mat_2_title', 'text', 'Moisture Content & Cobb Sizing Analysis', 230),
(590, 8, 'mat_2_desc', 'text', 'Electronic moisture analyzers and Cobb sizing testers measure board water absorption capacity to prevent carton curling and delamination.', 235),
(591, 8, 'mat_3_title', 'text', 'Spectrophotometric Ink & Delta-E Tolerance', 240),
(592, 8, 'mat_3_desc', 'text', 'Low-migration vegetable oil-based inks are calibrated with digital spectrophotometers to maintain Delta-E color variance under 1.5 across production.', 245),
(593, 8, 'mat_4_title', 'text', 'Adhesive Tack, Viscosity & Fiber-Tear Testing', 250),
(594, 8, 'mat_4_desc', 'text', 'Medical-grade adhesives and hot-melts are tested for bonding strength and guaranteed fiber tear under ambient, refrigerated, and deep-freeze temperatures.', 255),
(595, 8, 'faq_subtitle', 'text', 'Frequently Asked Questions', 260),
(596, 8, 'faq_title', 'text', 'Quality, Compliance & Audit FAQs', 265),
(597, 8, 'faq_intro', 'text', 'Explore detailed answers regarding our pharmaceutical packaging audit procedures, Certificate of Analysis (CoA) dispatch, line clearance verification, and laboratory testing protocols.', 270),
(598, 8, 'faq_1_q', 'text', 'Can our Quality Assurance and Regulatory team conduct an on-site facility audit?', 275),
(599, 8, 'faq_1_a', '', 'Yes, absolutely. We regularly host scheduled facility audits for multinational pharmaceutical manufacturers, regulatory authorities, and independent inspection bodies. We provide full access to our SOPs, equipment validation documentation, calibration logs, and cGMP production floors in Korangi Creek, Karachi.', 280),
(600, 8, 'faq_2_q', 'text', 'Do you provide a Certificate of Analysis (CoA) with every delivered batch?', 285),
(601, 8, 'faq_2_a', '', 'Yes. Every dispatched shipment is accompanied by a formal Certificate of Analysis (CoA) and Certificate of Conformance (CoC) signed by our QA Manager, detailing substrate GSM, caliper, moisture levels, ink batch numbers, barcode scan grades, and line clearance verification.', 290),
(602, 8, 'faq_3_q', 'text', 'How is line clearance managed between different customer packaging runs?', 295),
(603, 8, 'faq_3_a', '', 'We enforce strict 3-tier cGMP line clearance SOPs. Before any new job begins, the previous job materials, plates, cutting dies, waste, and documentation are completely cleared from the packaging cell. Line clearance is physically inspected and dual-signed by the Line Incharge and the QA Inspector before machine startup.', 300),
(604, 8, 'faq_4_q', 'text', 'What spectrophotometric color tolerances (Delta-E) do you guarantee?', 305),
(605, 8, 'faq_4_a', '', 'Our offset presses operate with closed-loop inline spectrophotometry and densitometry calibrated to X-Rite Pantone digital color standards. We maintain Delta-E (╬öE) color variances under 1.5 to guarantee exact brand shade consistency across multiple batches over years of production.', 310),
(606, 8, 'faq_5_q', 'text', 'How is Braille embossing verified on pharmaceutical cartons?', 315),
(607, 8, 'faq_5_a', '', 'Braille embossing is applied in-line using precision CNC tooling compliant with the Marburg Medium standard (European Directive 2004/27/EC). Our QA laboratory verifies dot height (0.20 mm standard) and dot spacing across sampling sheets using calibrated optical depth micrometers.', 320),
(608, 8, 'faq_6_q', 'text', 'What is your procedure for Corrective and Preventive Actions (CAPA)?', 325),
(609, 8, 'faq_6_a', '', 'Under our ISO 9001:2015 QMS framework, any identified non-conformance initiates a structured CAPA investigation utilizing 5-Why root-cause analysis and Ishikawa fishbone diagrams. Corrective actions are implemented, documented, and audited for long-term effectiveness within 14 business days.', 330),
(610, 8, 'cta_title', 'text', 'Schedule a Facility Audit or Request Quality Manual', 335),
(611, 8, 'cta_desc', 'text', 'Speak directly with our Quality Assurance Directorate to arrange an on-site audit, request technical compliance dossiers, or review our laboratory testing capabilities.', 340),
(613, 4, 'sliding_badge', 'text', 'PATIENT-CENTRIC PACKAGING INNOVATION', 112),
(614, 4, 'sliding_title', 'text', 'Sliding Pack', 114),
(615, 4, 'sliding_desc', 'richtext', '<p>The <strong>Sliding Pack</strong> is an engineered secondary packaging system combining a rigid outer paperboard sleeve with an integrated smooth-glide inner slide drawer or tray. Developed for patient convenience, dose adherence, and brand distinction, it offers a sustainable paperboard alternative to rigid plastic clamshells.</p><ul style=\"padding-left:1.25rem; color:var(--text-body); margin: 1rem 0;\"><li><strong>Child-Resistant &amp; Senior-Friendly:</strong> Engineered mechanical locking tabs and tactile friction stops prevent accidental slide-out while ensuring easy senior access.</li><li><strong>Unit-Dose &amp; Device Protection:</strong> Custom die-cut retention cavities securely hold solid oral blister cards, pre-filled syringes (PFS), diagnostic kits, and vials.</li><li><strong>Integrated Dose Compliance:</strong> Expansive multi-panel printable surfaces accommodate daily or weekly calendarized dosing matrices and clinical instructions.</li><li><strong>Tamper-Evident Security:</strong> Frangible fiber-tear tabs provide unmistakable visual evidence upon first opening.</li><li><strong>Eco-Friendly Paperboard:</strong> 100% recyclable virgin folding boxboard (FBB / SBS) reducing plastic packaging footprint by up to 60%.</li></ul>', 116),
(616, 4, 'sliding_image', 'image', 'assets/images/prod_pill_folders.jpg', 118),
(617, 4, 'qa_system_badge', 'text', 'AUTOMATED DIGITAL PROOFING &amp; INSPECTION', 119),
(618, 4, 'qa_system_title', 'text', 'Electronic Verification Quality Assurance (QA) System', 120),
(619, 4, 'qa_system_desc', 'richtext', '<p style=\"font-size:1.02rem; line-height:1.7; color:var(--navy-dark); font-weight:600; background:rgba(0,168,150,0.06); border-left:4px solid var(--teal-brand); padding:0.85rem 1rem; border-radius:0 6px 6px 0; margin-bottom:1rem;\">Prince Art Packages (Pvt) Ltd achieved state-of-the-art Electronic Verification Quality Assurance (QA) System that automated print and packaging inspection solution designed to compare printed samples against client approved electronic master files (PDFs). It enables our clients to reduces stress and testing for our supplied materials.</p><ul style=\"padding-left:1.25rem; color:var(--text-body); margin: 1rem 0;\"><li><strong>Master PDF Comparator:</strong> Automatically cross-references scanned press sheets against approved electronic master files (PDFs) pixel-by-pixel to catch discrepancies before delivery.</li><li><strong>Micro-Text &amp; Regulatory Copy Verification:</strong> Detects missing or broken characters, punctuation shifts, and micro-text variations down to 30 microns.</li><li><strong>Barcode &amp; 2D DataMatrix Grading:</strong> Automated decoding and verification of linear barcodes, GS1 DataMatrix, and Pharmacodes to ensure 100% readability on automated packaging lines.</li><li><strong>Braille Accuracy Verification:</strong> Measures Marburg-standard Braille dot height, spacing, and translation accuracy in full compliance with European Directive 2004/27/EC.</li><li><strong>Zero-Defect Client Assurance:</strong> Eliminates human proofreading fatigue, minimizes client incoming quarantine inspection time, and ensures 100% audit-ready packaging lots.</li></ul>', 121),
(620, 1, 'feat_7_title', 'text', 'Slider Pack', 1201),
(621, 1, 'feat_7_text', 'text', 'Two-piece sliding drawer carton with ergonomic pull-out tray, tamper-evidence compatible, fully printable and GS1 serialization ready for high-speed cartoning lines.', 1202),
(622, 1, 'feat_7_image', 'image', 'assets/images/prod_slider_pack.jpg', 1203),
(623, 6, 'p9_tag', 'text', 'SLIDING DRAWER CARTON', 196),
(624, 6, 'p9_title', 'text', 'Slider Pack', 197),
(625, 6, 'p9_desc', 'text', 'Two-piece sliding drawer carton with a printed outer sleeve and an inner pull-out tray. Ergonomic finger-pull tab, full-panel printable surfaces, tamper-evidence compatible and GS1 serialization ready.', 198),
(626, 6, 'p9_image', 'image', 'assets/images/prod_slider_pack.jpg', 199);

-- --------------------------------------------------------

--
-- Table structure for table `cta_buttons`
--

CREATE TABLE `cta_buttons` (
  `id` int(11) NOT NULL,
  `page_id` int(11) NOT NULL,
  `label` varchar(150) NOT NULL,
  `url` varchar(500) NOT NULL,
  `action_type` varchar(20) NOT NULL DEFAULT 'link',
  `style` varchar(50) NOT NULL DEFAULT 'btn-gold',
  `icon` varchar(100) DEFAULT NULL,
  `placement` varchar(100) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cta_buttons`
--

INSERT INTO `cta_buttons` (`id`, `page_id`, `label`, `url`, `action_type`, `style`, `icon`, `placement`, `sort_order`, `is_active`) VALUES
(3, 56, 'How to Contact us', 'contact', 'popup', '', NULL, 'header', 10, 1),
(4, 1, 'Explore Products & Capabilities', 'products', 'link', 'btn-gold', 'ri-arrow-right-line', 'hero', 10, 1),
(5, 1, 'How to Contact us', 'contact', 'link', 'btn-gold', 'ri-file-list-3-line', 'hero', 20, 1),
(6, 1, 'Specifications', 'product-detail.php?slug=printed-cartons', 'link', 'btn-gold', NULL, 'feat_cartons', 10, 1),
(7, 1, 'Specifications', 'product-detail.php?slug=leaf-inserts', 'link', 'btn-gold', NULL, 'feat_leaflets', 10, 1),
(8, 1, 'Specifications', 'product-detail.php?slug=printed-labels', 'link', 'btn-gold', NULL, 'feat_labels', 10, 1),
(9, 1, 'Learn About Innovation & Technology', 'innovation.php', 'link', 'btn-gold', 'ri-lightbulb-line', 'banner', 10, 1),
(10, 2, 'Schedule a Facility Audit', 'contact', 'link', 'btn-gold', 'ri-calendar-check-line', 'about_bottom', 10, 1),
(11, 2, 'Contact Technical Sales', 'contact', 'link', 'btn-outline-navy', 'ri-phone-line', 'about_bottom', 20, 1),
(12, 6, 'Request Quotation & Samples', 'contact', 'link', 'btn-gold', 'ri-file-list-3-line', 'hero', 10, 1),
(13, 6, 'Explore 3D-Engravix™ Technology', 'innovation.php', 'link', 'btn-teal', 'ri-lightbulb-line', 'hero', 20, 1),
(14, 7, 'How to Contact us', 'contact', 'link', 'btn-gold', 'ri-arrow-right-line', 'hero', 10, 1),
(16, 7, 'Request a Facility Audit', 'contact', 'link', 'btn-gold', 'ri-calendar-check-line', 'bottom_cta', 10, 1),
(17, 7, 'How to Contact us', 'contact', 'link', 'btn-outline-navy', 'ri-file-list-3-line', 'bottom_cta', 20, 1),
(18, 4, 'Request Optical Security Samples', 'contact', 'link', 'btn-gold', 'ri-shield-check-line', 'hero', 10, 1),
(19, 4, 'How to Contact us', 'contact', 'link', 'btn-gold', 'ri-file-list-3-line', 'hero', 20, 1),
(20, 8, 'How to Contact us', 'contact', 'link', 'btn-gold', 'ri-file-list-3-line', 'quality_banner', 10, 1),
(21, 9, 'How to Contact us', 'contact', 'link', 'btn-gold', 'ri-file-list-3-line', 'industries_banner', 10, 1),
(22, 14, 'Request an Audit & Verification Samples', 'contact', 'link', 'btn-gold', 'ri-shield-check-line', 'case_studies_bottom', 10, 1),
(23, 11, 'Discuss Your Packaging Requirements', 'contact', 'link', 'btn-gold', 'ri-mail-send-line', 'blog_bottom', 10, 1),
(24, 5, 'Submit Quotation Request', '#', 'link', 'btn-gold', 'ri-send-plane-fill', 'form_submit', 10, 1),
(25, 7, 'Discuss Your Requirement', 'contact', 'link', 'btn-gold', NULL, 'cta_top', 0, 1),
(26, 7, 'Discuss Your Requirement', 'contact', 'link', 'btn-gold', NULL, 'cta_mid', 0, 1),
(27, 7, 'Discuss Your Requirement', 'contact', 'link', 'btn-gold', NULL, 'cta_bottom', 0, 1),
(28, 9, 'How to Contact us', 'contact', 'link', 'btn-gold', 'ri-file-list-3-line', 'banner', 1, 1),
(29, 8, 'How to Contact us', 'contact', 'link', 'btn-gold', 'ri-file-list-3-line', 'banner', 1, 1),
(30, 4, 'Request ColdSeal Samples', 'contact', 'link', 'btn-gold', NULL, 'coldseal_cta', 0, 1),
(31, 4, 'Request 3D-Engravix™ Demonstration', 'contact', 'link', 'btn-teal', NULL, 'engravix_cta', 0, 1),
(32, 2, 'Explore Packaging Solutions', 'products', 'link', 'btn-gold', 'ri-arrow-right-line', 'intro_cta', 10, 1),
(33, 2, 'How to Contact us', 'contact', 'link', 'btn-outline-navy', 'ri-file-list-3-line', 'intro_cta', 20, 1),
(34, 2, 'View Manufacturing Capabilities', 'capabilities', 'link', 'btn-navy', 'ri-settings-4-line', 'journey_cta', 10, 1),
(35, 2, 'Speak with Our Specialists', 'contact', 'link', 'btn-gold', 'ri-phone-line', 'journey_cta', 20, 1),
(36, 2, 'Schedule a Facility Audit', 'contact', 'link', 'btn-gold', 'ri-calendar-check-line', 'quality_compliance_cta', 10, 1),
(37, 2, 'View Quality Accreditations', 'quality', 'link', 'btn-outline-white', 'ri-external-link-line', 'quality_compliance_cta', 20, 1),
(38, 2, 'Discuss Your Requirements', 'contact', 'link', '', 'ri-chat-smile-3-line', 'diff_cta', 10, 1),
(39, 2, 'Have Additional Questions? Contact Our Technical Team', 'contact', 'link', '', 'ri-question-answer-line', 'faq_cta', 10, 1),
(40, 5, 'Send an Enquiry', '#enquiry-form', 'link', '', 'ri-mail-send-line', 'hero_cta', 5, 1),
(41, 1, 'About Prince Art', 'about', 'link', 'btn-navy', 'ri-arrow-right-line', 'values_cta', 10, 1),
(42, 1, 'Specifications', 'product-detail.php?slug=tamper-evident', 'link', 'btn-gold', NULL, 'feat_tamper', 10, 1),
(43, 1, 'Specifications', 'product-detail.php?slug=coldseal-blister-wallet', 'link', 'btn-gold', NULL, 'feat_coldseal', 10, 1),
(44, 1, 'Specifications', 'product-detail.php?slug=3d-engravix', 'link', 'btn-gold', NULL, 'feat_anticounterfeit', 10, 1),
(45, 1, 'Explore Our Capabilities', 'capabilities', 'link', 'btn-navy', 'ri-settings-4-line', 'why_choose_cta', 10, 1),
(46, 1, 'Explore Industry Solutions', 'industries.php', 'link', 'btn-navy', 'ri-building-line', 'industry_solutions_cta', 10, 1),
(47, 1, 'Explore Quality & Compliance', 'quality', 'link', 'btn-navy', 'ri-shield-check-line', 'quality_compliance_cta', 10, 1),
(48, 1, 'Explore Case Studies & Results', 'case-studies.php', 'link', 'btn-navy', 'ri-article-line', 'social_proof_cta', 10, 1),
(49, 1, 'Have More Questions? Contact Our Technical Team', 'contact', 'link', 'btn-navy', 'ri-question-answer-line', 'faq_cta', 10, 1),
(50, 6, 'How to Contact us', 'contact.php', 'link', 'btn-gold', 'ri-mail-send-line', 'hero', 10, 1);

-- --------------------------------------------------------

--
-- Table structure for table `leads`
--

CREATE TABLE `leads` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `company` varchar(150) DEFAULT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `product_type` varchar(150) DEFAULT NULL,
  `quantity` varchar(100) DEFAULT NULL,
  `specifications` text DEFAULT NULL,
  `message` text DEFAULT NULL,
  `source_button` varchar(255) DEFAULT NULL,
  `source_page` varchar(255) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `status` enum('new','contacted','quoted','won','lost') NOT NULL DEFAULT 'new',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leads`
--

INSERT INTO `leads` (`id`, `name`, `company`, `email`, `phone`, `product_type`, `quantity`, `specifications`, `message`, `source_button`, `source_page`, `ip_address`, `user_agent`, `status`, `created_at`) VALUES
(1, 'shahrukh shahid', 'Noiseus', 'shahrukhshahid.242@gmail.com', '03352965921', 'Leaf-Inserts', '100', NULL, '', NULL, NULL, NULL, NULL, 'new', '2026-08-24 10:11:37'),
(2, 'shahrukh shahid', 'Noiseus', 'shahrukhshahid.242@gmail.com', '03352965921', 'Leaf-Inserts', '100', NULL, '', NULL, NULL, NULL, NULL, 'new', '2026-08-24 10:13:16'),
(3, 'shahrukh shahid', 'Noiseus', 'shahrukhshahid.242@gmail.com', '+923352965921', 'Printed Cartons', '9000', '', '', NULL, NULL, NULL, NULL, 'new', '2026-08-24 11:17:39'),
(4, 'shahrukh shahid', 'Noiseus', 'shahrukhshahid.242@gmail.com', '+923352965921', 'Printed Cartons', '9000', '', '', NULL, NULL, NULL, NULL, 'new', '2026-08-24 11:24:04'),
(6, 'shahrukh shahid', 'Noiseus', 'shahrukhshahid.242@gmail.com', '+923352965921', 'Printed Labels', '', '', '', NULL, NULL, NULL, NULL, 'new', '2026-09-02 13:03:24'),
(7, 'shahrukh shahid', 'Noiseus', 'shahrukhshahid.242@gmail.com', '+923352965921', 'Tamper Evident Cartons & Labels', '', '', '', NULL, NULL, NULL, NULL, 'new', '2026-09-02 13:08:51'),
(8, 'shahrukh shahid', 'Noiseus', 'shahrukhshahid.242@gmail.com', '+923352965921', 'Printed Labels', '', '', '', NULL, NULL, NULL, NULL, 'new', '2026-09-03 12:07:44'),
(9, 'Dr. Salman Ahmed', 'Getz Pharma Manufacturing Unit', 'salman.ahmed@example.com', '+92 300 9876543', 'Printed Cartons', '100,000 Cartons', '300 GSM GC1 FBB Board, Reverse Tuck End with Marburg Braille', 'Testing dynamic button tracking from Header Navbar Quote Button', 'Header Navbar — Request a Quote Button', 'http://localhost/pap-dashboard-OLD5/public_site/products.php', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', 'new', '2026-09-03 14:12:12'),
(10, 'Julia Miller', 'TurboJot', 'julia@turbojot.com', '2158218810', 'Leaf-inserts', '', '', 'Have you tried TurboJot yet? It’s a new platform that automates website form submissions across thousands or even millions of websites. Just upload your list of websites, enter your message and company information, and TurboJot finds the forms and submits it for you automatically. You only pay for successful submissions. It’s the most effective marketing channel available today. Try it out here: https://turbojot.com/register', NULL, NULL, NULL, NULL, 'contacted', '2026-09-13 16:19:30'),
(11, 'Eshan Saeed', 'Saima packageing', 'ishansaeed888@gmail.com', '+923142214101', 'Printed Cartons', '', 'Country: Pakistan\nRequirement: Ek company ki pahchan quality control ka hand me hai\nAttachment: assets/uploads/quotes/rfq_8711c648941fdffc3745f22062fefb61.pdf', 'SAP and ERP software use saima packageing', NULL, NULL, NULL, NULL, 'new', '2026-10-22 03:12:31'),
(12, 'Eshan Saeed', 'Saima packageing', 'ishansaeed888@gmail.com', '+923142214101', 'Printed Cartons', '', 'Country: Pakistan\nRequirement: Ek company ki pahchan quality control ka hand me hai\nAttachment: assets/uploads/quotes/rfq_d7acc4e6d501a8fa37fc99c6842040ee.pdf', 'SAP and ERP software use saima packageing', NULL, NULL, NULL, NULL, 'new', '2026-10-22 03:12:35'),
(13, 'Eshan Saeed', 'Saima packageing', 'ishansaeed888@gmail.com', '+923142214101', 'Printed Cartons', '', 'Country: Pakistan\nRequirement: Ek company ki pahchan quality control ka hand me hai\nAttachment: assets/uploads/quotes/rfq_8cba4ca841a57ba85f9f362159a3ff03.pdf', 'SAP and ERP software use saima packageing', NULL, NULL, NULL, NULL, 'new', '2026-10-22 03:12:35'),
(14, 'khalil choudhary', 'UK-PAKISTAN TRADE & INVESTMENT FORUM', 'mkc@ukpaktech.org.uk', '+447500613858', 'we would like to discuss marketing of your products to UK and European Pharmaceutical industry', '', 'Country: United Kingdom\nRequirement: we would like to discuss marketing of your products to UK and European Pharmaceutical industry', 'looking forward to discuss marketing of your products in UK & Europe', NULL, NULL, NULL, NULL, 'new', '2026-11-07 13:32:41');

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `username` varchar(50) NOT NULL,
  `attempted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` int(11) NOT NULL,
  `filename` varchar(255) NOT NULL,
  `filepath` varchar(500) NOT NULL,
  `alt_text` varchar(255) DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `media`
--

INSERT INTO `media` (`id`, `filename`, `filepath`, `alt_text`, `uploaded_at`) VALUES
(3, '3D Engravix - Security Carton.jpg', 'assets/uploads/3d-engravix-carton-security-packaging.jpg', '3D-Engravix™ Micro-Optic Anti-Counterfeit Security Carton with Holographic Lens', '2026-09-19 17:16:19'),
(4, 'ColdSeal Blister Wallet (30 Tabs) with Box.jpg', 'assets/uploads/coldseal-blister-wallet-30-tabs-with-box.jpg', 'ColdSeal Blister Wallet 30 Tablets with Matching Secondary Outer Carton Box', '2026-09-19 17:16:19'),
(5, 'Cold Seal Injection Wallet with Box (SafeClosure PFS).jpg', 'assets/uploads/safeclosure-pfs-injection-wallet-with-box.jpg', 'SafeClosure PFS Injection Wallet with Box for Pre-Filled Syringes', '2026-09-19 17:16:19'),
(6, 'Eivita 2 Blister Wallet with 3D Engravix.jpg', 'assets/uploads/eivita-2-blister-wallet-with-3d-engravix.jpg', 'Eivita 2 Blister Wallet featuring 3D-Engravix™ Optical Authentication Emblem', '2026-09-19 17:16:19'),
(7, 'ColdSeal 3 Individual Wallets of 10s Tab with Calendar Dispenser Box.jpg', 'assets/uploads/coldseal-3-individual-blister-wallets.jpg', 'ColdSeal 3 Individual Blister Wallets of 10s with Calendar Dispenser Box', '2026-09-19 17:16:19'),
(8, 'ColdSeal Jiggle Roller Hand Tool.jpg', 'assets/uploads/coldseal-jiggle-sealing-roller-tool.jpg', 'ColdSeal Jiggle Roller Hand Sealing Tool for Heat-Free Pressure Sealing', '2026-09-19 17:16:19'),
(9, 'ColdSeal Blister Packaging Standard.jpg', 'assets/uploads/prod-cold-seal-blister-packaging.jpg', 'ColdSeal Heat-Free Eco-Friendly Pharmaceutical Blister Packaging', '2026-09-19 17:16:19');

-- --------------------------------------------------------

--
-- Table structure for table `nav_links`
--

CREATE TABLE `nav_links` (
  `id` int(11) NOT NULL,
  `label` varchar(100) NOT NULL,
  `url` varchar(500) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `open_new_tab` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nav_links`
--

INSERT INTO `nav_links` (`id`, `label`, `url`, `sort_order`, `is_active`, `open_new_tab`) VALUES
(2, 'About', 'about', 20, 1, 0),
(3, 'Products', 'products', 30, 1, 0),
(4, 'Packaging Consultant', 'capabilities', 40, 1, 0),
(5, 'Innovation', 'innovation', 50, 1, 0),
(6, 'Quality', 'quality', 60, 1, 0),
(7, 'Clients & Industries', 'industries', 70, 1, 0),
(8, 'Blog', 'blog', 80, 1, 0),
(9, 'Contact', 'contact', 90, 1, 0),
(10, 'Home', 'index', 10, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` int(11) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `title` varchar(150) NOT NULL,
  `meta_title` varchar(160) DEFAULT NULL,
  `meta_description` varchar(300) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `slug`, `title`, `meta_title`, `meta_description`, `updated_at`) VALUES
(1, 'home', 'Prince Art Packages — Pharmaceutical Secondary Packaging Manufacturer', 'Prince Art Packages ? Pharmaceutical Secondary Packaging Manufacturer', 'ISO 9001:2015 & FSC certified pharmaceutical secondary packaging manufacturer in Karachi, Pakistan. High-speed printed cartons, prescribing leaflets, and roll labels.', '2026-09-18 11:19:28'),
(2, 'about', 'About Us', 'About Prince Art Packages | Pharmaceutical Packaging Manufacturer', 'Learn about Prince Art Packages, a pharmaceutical secondary packaging manufacturer providing cartons, leaflets, labels and specialized packaging solutions for regulated markets.', '2026-09-02 11:50:18'),
(4, 'innovation', 'Innovation & Technology', 'Innovation | Prince Art Packages', 'ColdSeal Blister Wallet and 3D-Engravix anti-counterfeit technology.', '2026-08-23 12:46:44'),
(5, 'contact', 'Contact / How to Contact us', 'Contact Prince Art Packages | Pharmaceutical Packaging', 'Contact Prince Art Packages for pharmaceutical packaging enquiries, product information, custom packaging requirements and manufacturing questions.', '2026-10-13 19:44:20'),
(6, 'products', 'Products', 'Pharmaceutical Secondary Packaging Products | Prince Art Packages', 'Folding cartons, leaf-inserts, printed labels, honeycomb separators, pill-folders, tamper-evident, 3D-Engravix™ and ColdSeal wallets.', '2026-08-24 11:22:34'),
(7, 'capabilities', 'Packaging Consultant', 'Manufacturing Capabilities & Production Capacity | Prince Art Packages', 'Integrated multi-stage production flow for high-volume pharmaceutical packaging.', '2026-10-12 11:34:11'),
(8, 'quality', 'Quality & Compliance', 'Quality Certifications & In-House Laboratory | Prince Art Packages', 'ISO 9001:2015 (KQ.2025.5393), FSC Chain of Custody (RR-COC-003348) and cGMP compliant with in-house lab testing.', '2026-08-24 11:22:34'),
(9, 'industries', 'Clients & Industries', 'Industries We Serve | Pharma, Healthcare & Biologics Packaging', 'Specialized secondary packaging for commercial pharmaceuticals, healthcare/OTC, and biologics & medical devices.', '2026-10-12 11:34:11'),
(10, 'sustainability', 'Sustainability', 'Sustainable & FSC Certified Packaging | Prince Art Packages', 'FSC Chain of Custody packaging and reduced-footprint manufacturing practices.', '2026-08-24 11:22:34'),
(11, 'blog', 'Blog', 'Pharmaceutical Packaging Insights & Technical Articles', 'Technical articles on pharmaceutical secondary packaging, cGMP compliance, ISO 9001:2015 quality, anti-counterfeiting, and ColdSeal blister innovation.', '2026-08-24 11:22:34'),
(12, 'privacy', 'Privacy Policy', 'Privacy Policy | Prince Art Packages', 'Privacy Policy for princeartpackages.com.', '2026-08-24 11:22:34'),
(13, 'terms', 'Terms & Conditions', 'Terms & Conditions | Prince Art Packages', 'Terms & Conditions for princeartpackages.com.', '2026-08-24 11:22:34'),
(14, 'case-studies', 'Case Studies', 'Case Studies & Manufacturing Results | Prince Art Packages', 'Client performance highlights — pending client-approved case study data.', '2026-08-24 11:22:34'),
(56, 'global', 'Global Header & Site-Wide', '', '', '2026-08-25 19:39:59');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(150) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `short_description` varchar(300) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `spec_sheet` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `meta_title` varchar(160) DEFAULT NULL,
  `meta_description` varchar(300) DEFAULT NULL,
  `is_published` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `category`, `short_description`, `description`, `spec_sheet`, `image_path`, `meta_title`, `meta_description`, `is_published`, `created_at`) VALUES
(1, 'Printed Cartons', 'printed-cartons', 'Secondary Packaging', 'Reverse tuck, crash lock, tamper-evident, and child-resistant cartons printed on food & pharma-grade virgin board.', 'Reverse tuck, crash lock, tamper-evident, and child-resistant cartons printed on food & pharma-grade virgin board.', NULL, 'assets/images/prod_cartons.jpg', NULL, NULL, 1, '2026-08-28 21:58:37'),
(2, 'Leaf-Inserts', 'leaf-inserts', 'Patient Information', 'Ultra-thin 27gsm to 60gsm prescribing information inserts, cross-folded or miniature outserts for automated packaging lines.', 'Ultra-thin 27gsm to 60gsm prescribing information inserts, cross-folded or miniature outserts for automated packaging lines.', NULL, 'assets/images/prod_leaflets.jpg', NULL, NULL, 1, '2026-08-28 21:58:37'),
(3, 'Printed Labels', 'printed-labels', 'Container Labeling', 'Self-adhesive roll labels for vials, bottles, ampoules, and destructible tamper-evident security seals with 2D barcode serialization.', 'Self-adhesive roll labels for vials, bottles, ampoules, and destructible tamper-evident security seals with 2D barcode serialization.', NULL, 'assets/images/prod_labels.jpg', NULL, NULL, 1, '2026-08-28 21:58:37'),
(4, 'Honeycomb Separators', 'honeycomb-separators', 'Protective Partitions', 'Protective cardboard honeycomb dividers and grid partitions designed to safeguard glass ampoules and liquid vials.', 'Protective cardboard honeycomb dividers and grid partitions designed to safeguard glass ampoules and liquid vials.', NULL, 'assets/images/prod_honeycomb.jpg', NULL, NULL, 1, '2026-08-28 21:58:37'),
(5, 'Pill-Folders', 'pill-folders', 'Dose Adherence', 'Paperboard medicine packaging wallets with integrated dose-tracking calendar compartments engineered to support patient adherence.', 'Paperboard medicine packaging wallets with integrated dose-tracking calendar compartments engineered to support patient adherence.', NULL, 'assets/images/prod_pill_folders.jpg', NULL, NULL, 1, '2026-08-28 21:58:37'),
(6, 'Tamper Evident Cartons & Labels', 'tamper-evident', 'Security Seals', 'Destructible security seals and tamper-evident carton structures that provide immediate, irreversible visual evidence.', 'Destructible security seals and tamper-evident carton structures that provide immediate, irreversible visual evidence.', NULL, 'assets/images/prod_tamper_labels.jpg', NULL, NULL, 1, '2026-08-28 21:58:37'),
(7, '3D-Engravix™', '3d-engravix', 'Optical Anti-Counterfeit', 'Proprietary micro-structured optical security feature integrated directly onto printed cartons for instant visual authentication.', 'Proprietary micro-structured optical security feature integrated directly onto printed cartons for instant visual authentication.', NULL, 'assets/images/engravix.jpg', NULL, NULL, 1, '2026-08-28 21:58:37'),
(8, 'ColdSeal Blister Wallet', 'coldseal-blister-wallet', 'Pressure-Sealed Eco Packaging', 'Pressure-sealed (non-heat-sealed) paperboard blister packaging wallet encapsulating blister cards without heat.', 'Pressure-sealed (non-heat-sealed) paperboard blister packaging wallet encapsulating blister cards without heat.', NULL, 'assets/images/coldseal.jpg', NULL, NULL, 1, '2026-08-28 21:58:37'),
(9, 'Slider Pack', 'slider-pack', 'Secondary Packaging', 'Sliding drawer-style pharmaceutical carton with an outer sleeve and inner pull-out tray for ergonomic patient access, GS1-barcode compliance, and high-speed cartoning line compatibility.', '<p>The <strong>Slider Pack</strong> is a two-piece sliding drawer carton consisting of a printed outer sleeve and a separate inner tray that glides smoothly in and out. It offers an elegant, ergonomic opening experience and is widely adopted by pharmaceutical brands for premium tablet and capsule packaging where patient compliance and brand differentiation are key priorities.</p>\n<ul>\n<li><strong>Two-Piece Sliding Structure:</strong> Outer sleeve telescopes over the inner tray with a precision-calibrated sliding tolerance for smooth, consistent operation on automated cartoning lines.</li>\n<li><strong>Finger-Pull Tab:</strong> Integrated die-cut tab on the inner tray base for easy patient opening — ideal for elderly and arthritis-friendly packaging standards.</li>\n<li><strong>Full-Panel Printing:</strong> All four outer sleeve panels and the inner tray base panel are printable, maximising branding real estate and regulatory text space.</li>\n<li><strong>Tamper Evidence Integration:</strong> Compatible with printed tear-strips, shrink-band seals, and adhesive tamper-evident labels applied over the sleeve-tray junction.</li>\n<li><strong>High-Speed Compatible:</strong> Engineered to run on standard linear and rotary cartoning machines (Uhlmann, Marchesini, IMA) at rated line speeds.</li>\n<li><strong>GS1 Barcode & Serialization Ready:</strong> Dedicated on-pack zones for linear barcodes, 2D DataMatrix serialization codes, batch/lot numbers, and QR codes.</li>\n<li><strong>Substrate Options:</strong> SBS (350–450 GSM), Coated Duplex, FSC-certified boards; with matte, gloss, or soft-touch lamination options.</li>\n</ul>', '{\"Board Options\":\"SBS 350\\u2013450 GSM, Coated Duplex, FSC-certified\",\"Printing\":\"Offset 4+4c, Pantone Spot, UV Fluorescent Inks\",\"Finishing\":\"Matte \\/ Gloss \\/ Soft-Touch Lamination, Spot UV, Hot Foil\",\"Inner Tray\":\"Full panel printable, glued base, precision-folded edges\",\"Tamper Evidence\":\"Tear-strip, shrink-band, or adhesive seal compatible\",\"Machine Compatibility\":\"Uhlmann, IMA, Marchesini, Romaco, Bosch cartoners\",\"Compliance\":\"GS1 \\/ 2D DataMatrix, EN 16679 Tamper Evident, cGMP\",\"Minimum Order\":\"5,000 units per specification\"}', 'assets/images/prod_slider_pack.jpg', 'Slider Pack | Sliding Drawer Pharmaceutical Carton | Prince Art Packages', 'Precision-engineered Slider Pack two-piece sliding drawer cartons for pharmaceutical tablets & capsules. GS1 serialization ready, tamper-evident, high-speed cartoning line compatible.', 1, '2026-10-13 12:46:24');

-- --------------------------------------------------------

--
-- Table structure for table `product_media`
--

CREATE TABLE `product_media` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `media_type` enum('image','video') NOT NULL DEFAULT 'image',
  `media_url` varchar(500) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 10,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_media`
--

INSERT INTO `product_media` (`id`, `product_id`, `media_type`, `media_url`, `title`, `sort_order`, `created_at`) VALUES
(1, 1, 'image', 'assets/images/cartons.jpg', 'High-Speed Printed Cartons Die-Cutting & Finishing', 10, '2026-10-12 11:57:05'),
(2, 1, 'image', 'assets/uploads/3d-engravix-carton-security-packaging.jpg', 'Tamper-Evident Security Carton with Micro-Optic Foil', 20, '2026-10-12 11:57:05'),
(3, 1, 'video', 'https://www.youtube.com/watch?v=I8-X_OuVEDc', 'High-Speed Blister Packing & Cartoning Demonstration', 30, '2026-10-12 11:57:05'),
(4, 9, 'image', 'assets/images/prod_slider_pack.jpg', 'Slider Pack — Pharmaceutical Sliding Drawer Carton', 10, '2026-10-13 12:46:24'),
(5, 9, 'image', 'assets/images/prod_slider_pack_closed.jpg', 'Slider Pack — Premium Printed Sleeve with Serialization Panel', 20, '2026-10-13 12:46:24'),
(6, 9, 'image', 'assets/images/prod_slider_pack_detail.jpg', 'Slider Pack — Structural Detail: Outer Sleeve & Inner Tray Components', 30, '2026-10-13 12:46:24');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`setting_key`, `setting_value`) VALUES
('admin_captcha_type', 'turnstile'),
('company_address', 'Korangi Creek Industrial Park, Karachi, Pakistan'),
('company_email', 'info@princeartpackages.com'),
('company_phone', '(021) 35123281'),
('custom_sitemap_urls', ''),
('default_meta_description', ''),
('facebook_url', 'https://facebook.com'),
('ga4_measurement_id', 'G-H9ME0LH50E'),
('gsc_verification_tag', '<meta name=\"google-site-verification\" content=\"kQQoiCL3hnXs1dIy2DK9WIGsY6NbsRzyMwVZPHzA7kM\" />'),
('instagram_url', 'https://instagram.com'),
('linkedin_url', 'https://linkedin.com'),
('llms_txt_content', '# Prince Art Packages (Private) Limited\r\n\r\n> Specialized ISO 9001:2015 and cGMP-compliant pharmaceutical secondary packaging manufacturer based in Karachi, Pakistan.\r\n\r\n## Company\r\n\r\nPrince Art Packages (Private) Limited is a pharmaceutical secondary packaging manufacturer serving the pharmaceutical industry from Karachi, Pakistan.\r\n\r\n## Manufacturing & Quality\r\n\r\n* Two dedicated manufacturing units in Korangi Creek Industrial Park, Karachi.\r\n* ISO 9001:2015 certified — Certificate No. KQ.2025.5393.\r\n* FSC Chain of Custody certified — RR-COC-003348 / FSC-C222205.\r\n* cGMP and WHO-GMP compliant manufacturing processes, including line clearance.\r\n\r\n## Products\r\n\r\n* Folding & Printed Cartons\r\n* High-Density Prescribing Information Leaflets (PIL) & Outserts\r\n* Small-Diameter Vial & Ampoule Printed Labels\r\n* Glass Ampoule Honeycomb Separators\r\n* Dose Adherence Pill-Folders\r\n* Tamper-Evident Security Cartons\r\n* 3D-Engravix™ Optical Security Packaging\r\n* ColdSeal Blister Wallets\r\n\r\n## Website\r\n\r\n* Main Website: https://princeartpackages.com/\r\n* Products: https://princeartpackages.com/products\r\n* Quality & cGMP: https://princeartpackages.com/quality\r\n* Capabilities: https://princeartpackages.com/capabilities\r\n* Innovation & Anti-Counterfeit Solutions: https://princeartpackages.com/innovation\r\n* Technical Articles: https://princeartpackages.com/blog\r\n* Contact: https://princeartpackages.com/contact\r\n\r\n## Locations\r\n\r\n### Plant Unit 1\r\n\r\nWH-17-A8, ST-1, Sector 38, Korangi Creek Industrial Park, Karachi, Pakistan\r\n\r\n### Plant Unit 2\r\n\r\nPlot 239, Opp. Masco, Main Korangi Creek Road, Karachi, Pakistan\r\n\r\n## Contact\r\n\r\n* Phone: (021) 35123281\r\n* Email: info@princeartpackages.com\r\n* Sales: sales@princeartpackages.com'),
('notification_email', 'princeartpress@gmail.com'),
('robots_txt_content', 'User-agent: *\r\nAllow: /\r\n\r\nDisallow: /admin/\r\nDisallow: /includes/\r\nDisallow: /scratch/\r\nDisallow: /database/\r\n\r\nSitemap: https://princeartpackages.com/sitemap.xml'),
('site_base_url', 'https://princeartpackages.com'),
('site_title', 'Prince Art Packages (Private) Limited'),
('smtp_from_email', 'sales@princeartpackages.com'),
('smtp_from_name', 'Prince Art Packages'),
('smtp_host', 'smtp.gmail.com'),
('smtp_port', '587'),
('smtp_security', 'tls'),
('turnstile_secret_key', '1x0000000000000000000000000000000AA'),
('turnstile_site_key', '1x00000000000000000000BB'),
('whatsapp_number', '+92 308 8848847');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_posts_pub_date` (`is_published`,`published_at`);

--
-- Indexes for table `case_studies`
--
ALTER TABLE `case_studies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `content_blocks`
--
ALTER TABLE `content_blocks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_block_per_page` (`page_id`,`block_key`);

--
-- Indexes for table `cta_buttons`
--
ALTER TABLE `cta_buttons`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cta_page_placement` (`page_id`,`placement`),
  ADD KEY `idx_cta_active_sort` (`is_active`,`sort_order`);

--
-- Indexes for table `leads`
--
ALTER TABLE `leads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_leads_status_date` (`status`,`created_at`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ip_time` (`ip_address`,`attempted_at`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nav_links`
--
ALTER TABLE `nav_links`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nav_active_sort` (`is_active`,`sort_order`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_prod_pub_cat` (`is_published`,`category`);

--
-- Indexes for table `product_media`
--
ALTER TABLE `product_media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `blog_posts`
--
ALTER TABLE `blog_posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `case_studies`
--
ALTER TABLE `case_studies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `content_blocks`
--
ALTER TABLE `content_blocks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=627;

--
-- AUTO_INCREMENT for table `cta_buttons`
--
ALTER TABLE `cta_buttons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `leads`
--
ALTER TABLE `leads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `nav_links`
--
ALTER TABLE `nav_links`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `product_media`
--
ALTER TABLE `product_media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `content_blocks`
--
ALTER TABLE `content_blocks`
  ADD CONSTRAINT `content_blocks_ibfk_1` FOREIGN KEY (`page_id`) REFERENCES `pages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cta_buttons`
--
ALTER TABLE `cta_buttons`
  ADD CONSTRAINT `cta_buttons_ibfk_1` FOREIGN KEY (`page_id`) REFERENCES `pages` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
