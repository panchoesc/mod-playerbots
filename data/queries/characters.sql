-- CHAR_SEL_MISSING_BOT_OWNERS SYNCH
SELECT ids.id FROM JSON_TABLE(?, '$[*]' COLUMNS(id INT UNSIGNED PATH '$')) ids LEFT JOIN characters c ON c.guid = ids.id WHERE c.guid IS NULL UNION ALL SELECT NULL

-- CHAR_SEL_ACCOUNT_SIGNATURE SYNCH
SELECT playerguid FROM petition_sign WHERE player_account = ? AND petitionguid = ?

-- CHAR_SEL_PETITION_SIGNERS SYNCH
SELECT playerguid FROM petition_sign WHERE petitionguid = ?

-- CHAR_SEL_ACCOUNT_COUNT SYNCH
SELECT COUNT(*) FROM characters WHERE account = ?

-- CHAR_SEL_PETITION_TYPE SYNCH
SELECT `type` FROM `petition` WHERE `petitionguid` = ?

-- CHAR_SEL_PET_IDS SYNCH
SELECT id FROM character_pet WHERE owner = ?

-- CHAR_SEL_BOT_UNUSED_NAME SYNCH
SELECT n.name FROM playerbots_names n LEFT OUTER JOIN characters c ON c.name = n.name WHERE c.guid IS NULL and n.gender = ? ORDER BY RAND() LIMIT 1

-- CHAR_DEL_BOT_ACCOUNTS SYNCH
DELETE FROM characters WHERE account IN (SELECT id FROM JSON_TABLE(?, '$[*]' COLUMNS(id INT UNSIGNED PATH '$')) ids)

-- CHAR_DEL_BOT_ORPHAN_ARENA_TEAM_MEMBER SYNCH
DELETE FROM arena_team_member WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_ARENA_TEAM SYNCH
DELETE FROM arena_team WHERE arenaTeamId NOT IN (SELECT arenaTeamId FROM arena_team_member)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_ACCOUNT_DATA SYNCH
DELETE FROM character_account_data WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_ACHIEVEMENT SYNCH
DELETE FROM character_achievement WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_ACHIEVEMENT_PROGRESS SYNCH
DELETE FROM character_achievement_progress WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_ACTION SYNCH
DELETE FROM character_action WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_ARENA_STATS SYNCH
DELETE FROM character_arena_stats WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_AURA SYNCH
DELETE FROM character_aura WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_ENTRY_POINT SYNCH
DELETE FROM character_entry_point WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_GLYPHS SYNCH
DELETE FROM character_glyphs WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_HOMEBIND SYNCH
DELETE FROM character_homebind WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_INVENTORY SYNCH
DELETE FROM character_inventory WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_ITEM_INSTANCE SYNCH
DELETE FROM item_instance WHERE owner_guid NOT IN (SELECT guid FROM characters) AND owner_guid > 0

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_PET SYNCH
DELETE FROM character_pet WHERE owner NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_PET_AURA BOTH
DELETE FROM pet_aura WHERE guid NOT IN (SELECT id FROM character_pet)

-- CHAR_DEL_BOT_ORPHAN_PET_SPELL BOTH
DELETE FROM pet_spell WHERE guid NOT IN (SELECT id FROM character_pet)

-- CHAR_DEL_BOT_ORPHAN_PET_SPELL_COOLDOWN BOTH
DELETE FROM pet_spell_cooldown WHERE guid NOT IN (SELECT id FROM character_pet)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_QUESTSTATUS SYNCH
DELETE FROM character_queststatus WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_QUESTSTATUS_REWARDED SYNCH
DELETE FROM character_queststatus_rewarded WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_REPUTATION SYNCH
DELETE FROM character_reputation WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_SKILLS SYNCH
DELETE FROM character_skills WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_SOCIAL SYNCH
DELETE FROM character_social WHERE friend NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_SPELL SYNCH
DELETE FROM character_spell WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_SPELL_COOLDOWN SYNCH
DELETE FROM character_spell_cooldown WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CHARACTER_TALENT SYNCH
DELETE FROM character_talent WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_CORPSE SYNCH
DELETE FROM corpse WHERE guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_GROUPS SYNCH
DELETE FROM `groups` WHERE leaderGuid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_GROUP_MEMBER SYNCH
DELETE FROM group_member WHERE memberGuid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_MAIL SYNCH
DELETE FROM mail WHERE receiver NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_MAIL_ITEMS SYNCH
DELETE FROM mail_items WHERE receiver NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_GUILD SYNCH
DELETE FROM guild WHERE leaderguid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_GUILD_BANK_EVENTLOG SYNCH
DELETE FROM guild_bank_eventlog WHERE guildid NOT IN (SELECT guildid FROM guild)

-- CHAR_DEL_BOT_ORPHAN_GUILD_MEMBER SYNCH
DELETE FROM guild_member WHERE guildid NOT IN (SELECT guildid FROM guild) OR guid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_GUILD_RANK SYNCH
DELETE FROM guild_rank WHERE guildid NOT IN (SELECT guildid FROM guild)

-- CHAR_DEL_BOT_ORPHAN_PETITION SYNCH
DELETE FROM petition WHERE ownerguid NOT IN (SELECT guid FROM characters)

-- CHAR_DEL_BOT_ORPHAN_PETITION_SIGN SYNCH
DELETE FROM petition_sign WHERE ownerguid NOT IN (SELECT guid FROM characters) OR playerguid NOT IN (SELECT guid FROM characters)

-- CHAR_SEL_BOT_NAMES SYNCH
SELECT name, gender FROM playerbots_names

-- CHAR_SEL_BOT_MAX_GUILD_NAME SYNCH
SELECT MAX(name_id) FROM playerbots_guild_names

-- CHAR_SEL_BOT_GUILD_NAME SYNCH
SELECT candidate FROM (SELECT COALESCE(NULLIF(CASE ? WHEN 'koKR' THEN n.name_koKR WHEN 'frFR' THEN n.name_frFR WHEN 'deDE' THEN n.name_deDE WHEN 'zhCN' THEN n.name_zhCN WHEN 'zhTW' THEN n.name_zhTW WHEN 'esES' THEN n.name_esES WHEN 'esMX' THEN n.name_esMX WHEN 'ruRU' THEN n.name_ruRU END, ''), n.name) AS candidate, n.name_id FROM playerbots_guild_names n) names LEFT OUTER JOIN guild e ON e.name = names.candidate WHERE e.guildid IS NULL AND names.name_id >= ? LIMIT 1

-- CHAR_SEL_BOT_ARENA_NAMES SYNCH
SELECT candidate FROM (SELECT COALESCE(NULLIF(CASE ? WHEN 'koKR' THEN n.name_koKR WHEN 'frFR' THEN n.name_frFR WHEN 'deDE' THEN n.name_deDE WHEN 'zhCN' THEN n.name_zhCN WHEN 'zhTW' THEN n.name_zhTW WHEN 'esES' THEN n.name_esES WHEN 'esMX' THEN n.name_esMX WHEN 'ruRU' THEN n.name_ruRU END, ''), n.name) AS candidate, n.name_id FROM playerbots_arena_team_names n) names LEFT OUTER JOIN arena_team e ON e.name = names.candidate WHERE e.arenateamid IS NULL

-- CHAR_SEL_PLAYER_GENDER SYNCH
SELECT gender FROM characters WHERE guid = ?

-- CHAR_SEL_ACCOUNT_NAMES SYNCH
SELECT name FROM characters WHERE account = ?

-- CHAR_SEL_CHARACTER_ACCOUNT SYNCH
SELECT account FROM characters WHERE guid = ?

-- CHAR_SEL_ACCOUNT_CLASSES SYNCH
SELECT class, name FROM characters WHERE account = ?

-- CHAR_SEL_FRIEND_IDS SYNCH
SELECT friend FROM character_social WHERE flags = 1

-- CHAR_SEL_OFFLINE_BY_CLASS SYNCH
SELECT guid, race FROM characters WHERE account = ? AND class = ? AND online = 0

-- CHAR_SEL_ACCOUNT_NAME_MATCH SYNCH
SELECT guid FROM characters WHERE account = ? AND name like ?

-- CHAR_SEL_GUILD_TASK_MAIL SYNCH
SELECT id, receiver FROM mail WHERE subject LIKE 'Guild Task%%' AND deliver_time <= ?

-- CHAR_DEL_GUILD_TASK_MAIL ASYNC
DELETE FROM mail WHERE subject LIKE 'Guild Task%%' AND deliver_time <= ?

-- CHAR_SEL_DUPLICATE_TASK_MAIL SYNCH
SELECT m.id, m.receiver FROM (SELECT MAX(id) AS id, subject, receiver FROM mail WHERE subject LIKE 'Guild Task%%' AND deliver_time <= ? GROUP BY subject, receiver) q JOIN mail m ON m.subject = q.subject WHERE m.id <> q.id AND m.deliver_time <= ?

-- CHAR_DEL_TASK_MAIL_IDS ASYNC
DELETE FROM mail WHERE id IN (SELECT id FROM JSON_TABLE(?, '$[*]' COLUMNS(id INT UNSIGNED PATH '$')) ids)

-- CHAR_SEL_ACCOUNT_CHARACTERS SYNCH
SELECT guid, name FROM characters WHERE account = ?

-- CHAR_SEL_BOT_GUILD_NAMES SYNCH
SELECT COALESCE(NULLIF(CASE ? WHEN 'koKR' THEN n.name_koKR WHEN 'frFR' THEN n.name_frFR WHEN 'deDE' THEN n.name_deDE WHEN 'zhCN' THEN n.name_zhCN WHEN 'zhTW' THEN n.name_zhTW WHEN 'esES' THEN n.name_esES WHEN 'esMX' THEN n.name_esMX WHEN 'ruRU' THEN n.name_ruRU END, ''), n.name) FROM playerbots_guild_names n

-- CHAR_SEL_GUILD_NAMES SYNCH
SELECT guildid, name FROM guild

-- CHAR_SEL_GUILD_LEADERS SYNCH
SELECT guildid, leaderguid FROM guild
