-- Measure a winning margin
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.heats (id TEXT PRIMARY KEY, first_ms BIGINT, second_ms BIGINT);

INSERT INTO unishop.heats VALUES ('Red', 12400, 12620), ('Gold', 11900, 11930), ('Blue', 12200, 12300);

SELECT id, first_ms, second_ms
FROM unishop.heats
ORDER BY id;

SELECT id, second_ms - first_ms AS margin
FROM unishop.heats
ORDER BY margin LIMIT 1;
