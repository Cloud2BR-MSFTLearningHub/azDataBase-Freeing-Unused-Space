SELECT
    SCHEMA_NAME(t.schema_id) AS schema_name,
    t.name AS table_name,
    SUM(CASE WHEN p.index_id IN (0, 1) THEN p.row_count ELSE 0 END) AS row_count,
    SUM(CAST(p.reserved_page_count AS bigint)) * 8.0 / 1024 AS reserved_mb,
    SUM(CAST(p.used_page_count AS bigint)) * 8.0 / 1024 AS used_mb,
    SUM(CAST(p.reserved_page_count AS bigint) - CAST(p.used_page_count AS bigint)) * 8.0 / 1024 AS unused_mb
FROM sys.tables AS t
JOIN sys.dm_db_partition_stats AS p ON p.object_id = t.object_id
GROUP BY t.object_id, t.schema_id, t.name
ORDER BY reserved_mb DESC;
