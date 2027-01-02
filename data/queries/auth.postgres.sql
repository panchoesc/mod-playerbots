-- LOGIN_SEL_ACCOUNT_PREFIX_ORDERED SYNCH
SELECT id FROM account WHERE account_pattern(username) COLLATE "default" ILIKE CONCAT(account_pattern(?::text), '%') ORDER BY id

-- LOGIN_SEL_ACCOUNT_PREFIX SYNCH
SELECT id FROM (SELECT 1) seed LEFT JOIN account ON account_pattern(username) COLLATE "default" ILIKE CONCAT(account_pattern(?::text), '%')
