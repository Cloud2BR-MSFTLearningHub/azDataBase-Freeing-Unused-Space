SELECT
    SCHEMA_NAME(t.schema_id) AS schema_name,
    t.name AS table_name,
    i.name AS index_name,
    i.type_desc AS index_type,
    SUM(CAST(p.used_page_count AS bigint)) * 8.0 / 1024 AS index_size_mb
FROM sys.tables AS t
JOIN sys.indexes AS i ON i.object_id = t.object_id
JOIN sys.dm_db_partition_stats AS p ON p.object_id = i.object_id AND p.index_id = i.index_id
GROUP BY t.schema_id, t.name, i.object_id, i.index_id, i.name, i.type_desc
ORDER BY index_size_mb DESC;
