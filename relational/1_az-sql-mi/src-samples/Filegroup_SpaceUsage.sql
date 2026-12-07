-- Data-file allocation and used space, aggregated once per filegroup.
SELECT 
    fg.name AS filegroup_name,
    SUM(CAST(df.size AS bigint)) * 8.0 / 1024 AS total_size_mb,
    SUM(CAST(FILEPROPERTY(df.name, 'SpaceUsed') AS bigint)) * 8.0 / 1024 AS used_space_mb,
    SUM(CAST(df.size AS bigint) - CAST(FILEPROPERTY(df.name, 'SpaceUsed') AS bigint)) * 8.0 / 1024 AS free_space_mb
FROM 
    sys.filegroups AS fg
JOIN 
    sys.database_files AS df ON fg.data_space_id = df.data_space_id
WHERE df.type = 0
GROUP BY 
    fg.name
ORDER BY 
    total_size_mb DESC;
