-- Data files only. Use sys.dm_db_log_space_usage for transaction log usage.
WITH SpaceInfo AS (
    SELECT 
        file_id,
        type_desc,
        name AS file_name,
        physical_name,
        CAST(size AS bigint) * 8.0 / 1024 AS size_mb,
        CAST(FILEPROPERTY(name, 'SpaceUsed') AS bigint) * 8.0 / 1024 AS space_used_mb
    FROM 
        sys.database_files
    WHERE type = 0
)
SELECT 
    db_name.database_name,
    SUM(size_mb) AS total_size_mb,
    SUM(space_used_mb) AS used_space_mb,
    SUM(size_mb) - SUM(space_used_mb) AS free_space_mb
FROM 
    SpaceInfo,
    (SELECT DB_NAME() AS database_name) AS db_name
GROUP BY 
    db_name.database_name;
