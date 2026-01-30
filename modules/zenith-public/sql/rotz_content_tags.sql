-- -----------------------------------
-- Rise of the Zilart (ROTZ) Content Tags
-- -----------------------------------
-- Tags content that was added with the Rise of the Zilart expansion
-- and subsequent updates during the ROTZ era (April 2003 - September 2004)
--
-- Sources:
-- - April 14, 2003: http://www.playonline.com/comnews/200304152139.html
-- - July 17, 2003: http://www.playonline.com/comnews/200307172028.html
-- - October 21, 2003: http://www.playonline.com/comnewsus/200310210583.html
-- - December 16, 2003: http://www.playonline.com/comnewsus/200312162201.html
-- - February 26, 2004: http://www.playonline.com/comnewsus/200402264502.html
-- - April 22, 2004: http://www.playonline.com/comnewsus/200404226037.html
-- - June 29, 2004: http://www.playonline.com/comnewsus/040629fg5rh3.html
-- -----------------------------------

-- ============================================
-- April 14/17, 2003 - ROTZ Launch
-- ============================================

-- WHM Spells
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'erase';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'teleport-altep';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'teleport-yhoat';

-- RDM Spells
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'phalanx';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'dispel';

-- DRK Absorb Spells
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'absorb-str';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'absorb-dex';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'absorb-vit';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'absorb-agi';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'absorb-int';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'absorb-mnd';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'absorb-chr';

-- RDM Abilities
UPDATE `abilities` SET `content_tag` = 'ROTZ' WHERE `name` = 'convert';

-- BST Abilities
UPDATE `abilities` SET `content_tag` = 'ROTZ' WHERE `name` = 'call_beast';

-- RNG Abilities
UPDATE `abilities` SET `content_tag` = 'ROTZ' WHERE `name` = 'unlimited_shot';

-- ============================================
-- July 17, 2003
-- ============================================

-- WHM Spells
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'regen_ii';

-- BRD Songs
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'knights_minne_iv';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'bewitching_etude';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'valor_minuet_iv';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'logical_etude';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'sage_etude';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'swift_etude';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'puppets_operetta';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'vital_etude';

-- ============================================
-- October 21, 2003
-- ============================================

-- BLM Sleep Spells
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'sleepga';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'sleepga_ii';

-- ============================================
-- December 16, 2003
-- ============================================

-- PLD/DRK Spells
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'flash';
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'stun';

-- SMN Spells
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'earth_spirit';

-- ============================================
-- February 26, 2004
-- Dynamis San d'Oria, Windurst, Bastok, Jeuno
-- ============================================

-- Tag Dynamis city zones to ROTZ (using zone_settings misc field isn't the right approach)
-- These zones are already properly gated by Dynamis entry requirements
-- Trailmarking note: The entry system handles expansion gating

-- ============================================
-- April 22, 2004
-- ============================================

-- Traits - Subtle Blow added to NIN and MNK
-- Note: Subtle Blow is a base game trait for MNK, but was added to NIN in ROTZ
-- Only tag NIN's Subtle Blow to ROTZ (job 13 = NIN)
UPDATE `traits` SET `content_tag` = 'ROTZ' WHERE `traitid` = 67 AND `job` = 13;

-- SMN Spells
UPDATE `spell_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'thunder_spirit';

-- DRG Abilities
UPDATE `abilities` SET `content_tag` = 'ROTZ' WHERE `name` = 'spirit_link';

-- Strange Apparatus NPCs - Tag to ROTZ
UPDATE `npc_list` SET `content_tag` = 'ROTZ' WHERE `name` LIKE '%Strange_Apparatus%' OR `polutils_name` LIKE '%Strange Apparatus%';

-- Ballista Herald NPCs - Tag to ROTZ
-- Note: The Ballista system itself isn't fully coded, but Herald NPCs can be tagged
UPDATE `npc_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'Herald' AND `content_tag` IS NULL;

-- ============================================
-- June 29, 2004
-- Mannequins
-- ============================================

-- Fyi Chalmwoh (Mannequin NPC in Lower Jeuno)
UPDATE `npc_list` SET `content_tag` = 'ROTZ' WHERE `name` = 'Fyi_Chalmwoh';

-- ============================================
-- Dynamis Zone Trailmarking
-- Note: Zone-level content gating is handled via the Dynamis entry system
-- and prismatic hourglass requirements, not content_tag on zone_settings.
-- The zones listed below were added during ROTZ era:
--
-- February 2004: Dynamis-San_dOria (185), Dynamis-Windurst (187), 
--                Dynamis-Bastok (186), Dynamis-Jeuno (188)
-- April 2004:    Dynamis-Beaucedine (134), Dynamis-Xarcabard (135)
--
-- If zone-level content_tag is needed in the future, add:
-- UPDATE `zone_settings` SET `content_tag` = 'ROTZ' WHERE `zoneid` IN (185, 186, 187, 188, 134, 135);
-- ============================================
