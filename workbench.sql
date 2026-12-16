-- Build a knowledge graph of exhibits
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.exhibits (id TEXT PRIMARY KEY, parent TEXT, kind TEXT);

INSERT INTO unishop.exhibits VALUES ('Vase', 'Clay', 'Object'), ('Clay', 'Hall', 'Material'), ('Hall', NULL, 'Room'), ('Tile', 'Clay', 'Object');

SELECT id, parent
FROM unishop.exhibits
WHERE kind = 'Object'
ORDER BY id;

SELECT a.id, b.parent
FROM unishop.exhibits a
JOIN unishop.exhibits b ON a.parent = b.id
WHERE a.kind = 'Object'
ORDER BY a.id;
