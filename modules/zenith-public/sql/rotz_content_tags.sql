-- -----------------------------------
-- Rise of the Zilart (ROTZ) Content Tags
-- -----------------------------------
-- Tags content that was added with the Rise of the Zilart expansion
-- and subsequent updates during the ROTZ era (April 2003 - September 2004)
--
-- Note: FFXI launched in Japan on May 16, 2002. When NA launched on
-- October 28, 2003, Rise of the Zilart was bundled with the base game.
-- This file tags content added to JP servers during the ROTZ era.
--
-- === English Sources (PlayOnline patch notes) ===
-- - April 14, 2003: http://www.playonline.com/comnews/200304152139.html
-- - July 17, 2003: http://www.playonline.com/comnews/200307172028.html
-- - October 21, 2003: http://www.playonline.com/comnewsus/200310210583.html
-- - December 16, 2003: http://www.playonline.com/comnewsus/200312162201.html
-- - February 26, 2004: http://www.playonline.com/comnewsus/200402264502.html
-- - April 22, 2004: http://www.playonline.com/comnewsus/200404226037.html
-- - June 29, 2004: http://www.playonline.com/comnewsus/040629fg5rh3.html
--
-- === Japanese Sources (verification) ===
-- - ジラートの幻影 (ROTZ overview): https://wiki.ffo.jp/html/603.html
-- - ジラートミッション (ZM timeline): https://wiki.ffo.jp/html/279.html
-- - 2003年4月15日 VU (ROTZ launch): https://wiki.ffo.jp/html/32074.html
-- - 2003年7月17日 VU (Tu'Lia, Lv70 cap): https://wiki.ffo.jp/html/32067.html
-- - 2003年10月21日 VU (ZM finale): https://wiki.ffo.jp/html/32066.html
-- - Wikipedia JP (release dates): https://ja.wikipedia.org/wiki/ファイナルファンタジーXI
--
-- Key JP dates confirmed:
-- - 2003/04/15: Pre-release VU (Summoner unlocked for existing players)
-- - 2003/04/17: ジラートの幻影 retail release (SAM/NIN/DRG + new areas)
-- - 2003/07/17: Tu'Lia opened, Lv70 cap, AF for new jobs, Regen II, Etudes
-- - 2003/10/21: ZM finale (宿星の座), Sleepga/Sleepga II, new NMs
-- - 2003/12/16: Flash, Stun, synth cap 100, Storage, furniture recipes
-- -----------------------------------

-- ============================================
-- April 15/17, 2003 - ROTZ Launch
-- JP Source: https://wiki.ffo.jp/html/603.html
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
-- July 17, 2003 - Tu'Lia, Lv70 cap, new spells
-- JP Source: https://wiki.ffo.jp/html/32067.html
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
-- October 21, 2003 - ZM finale, new NMs
-- JP Source: https://wiki.ffo.jp/html/32066.html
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
-- December 16, 2003 - Synthesis Recipes
-- Source: https://ffxi.allakhazam.com/wiki/December_16,_2003_Update_Notes_(FFXI)
-- "The skill cap for synthesis skills has been raised to 100 (Veteran)."
-- "New synthesis recipes have been added for each type of skill."
-- "Mog House functions have been expanded with the addition of the 'Storage' menu item."
-- ============================================

-- FURNITURE RECIPES (Mog House expansion content)
-- Storage system added December 16, 2003
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Workbench';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Maple Table';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Simple Bed';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Tarutaru Stool';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Wicker Box';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Tarutaru Desk';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Oak Table';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Oak Bed';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Desk';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Mahogany Bed';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Chest';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Coffer';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Secretaire';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Chiffonier';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Bureau';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Commode';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = "Noble's Bed";
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Cabinet';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Dresser';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Royal Bed';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Armoire';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Bookshelf';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Royal Bookshelf';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Bronze Bed';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Millionaire Desk';

-- NINJA TOOLS (Ninjutsu added with ROTZ jobs - April 2003)
-- Ninja Tools AH category added: December 16, 2003 update
-- Source: https://ffxi.allakhazam.com/wiki/December_16,_2003_Update_Notes_(FFXI)
-- "Ninja Tools - Tools used to cast ninjutsu. (e.g. shihei)"
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Uchitake';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Shihei';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Tsurara';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Kodoku' AND `content_tag` IS NULL;
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Jusatsu';

-- WEAPONS (ROTZ content)
-- Uchigatana is a Great Katana for SAM/NIN (ROTZ jobs)
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Uchigatana';

-- ARMOR - Cursed Items (Abjuration system, Tu'Lia/Sky content)
-- High-level recipes added December 16, 2003 when skill cap raised to 100
-- Abjuration gear is ROTZ endgame content from Tu'Lia gods
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Cursed Hauberk';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Cursed Pumps';

-- ARMOR - Hachiman Set (SAM-only, ROTZ job)
-- Level 70 gear, Smithing 93-96 (skill cap raised Dec 2003)
-- Uses Viridian Urushi from ROTZ ENM battles (Bearclaw Pinnacle, Boneyard Gully)
-- Changing from COP to ROTZ as SAM is a ROTZ job
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Hachiman Jinpachi';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Hachiman Kote';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Hachiman Sune-Ate';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Hachiman Domaru';
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Hachiman Hakama';

-- FOOD (ROTZ content)
-- Pamama items use Pamamas (sold in Kazham, ROTZ region)
-- High-level cooking recipes added December 2003 when skill cap raised to 100
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Pamama Tart';      -- Cooking 56, uses Pamamas
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Navarin';          -- Cooking 77 (above original cap)
UPDATE `synth_recipes` SET `content_tag` = 'ROTZ' WHERE `ResultName` = 'Pamama au Lait';   -- Cooking 81, uses Pamamas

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
