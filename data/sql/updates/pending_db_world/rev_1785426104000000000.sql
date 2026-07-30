-- Localize the small-group module hub NPCs for Simplified Chinese clients.
DELETE FROM `creature_template_locale` WHERE `locale` = 'zhCN' AND `entry` IN (190010, 200003, 200005, 300000);
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`, `VerifiedBuild`) VALUES
(190010, 'zhCN', '幻化师', '装备幻化', NULL),
(200003, 'zhCN', '装备升级大师', '装备强化', NULL),
(200005, 'zhCN', '神话秘境大师', '钥石与秘境挑战', NULL),
(300000, 'zhCN', '克罗米', '副本重置', 0);
