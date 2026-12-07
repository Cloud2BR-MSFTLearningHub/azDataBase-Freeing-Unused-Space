# Azure SQL Database: <br/> Freeing Up Unused Space - Overview 

Costa Rica

[![GitHub](https://img.shields.io/badge/--181717?logo=github&logoColor=ffffff)](https://github.com/) [Cloud2BR OSS - Learning Hub](https://github.com/Cloud2BR-MSFTLearningHub)

Last updated: 2025-07-16

----------

> To optimize your Azure SQL Database, you can use several strategies: 

<details>
<summary><b>Table of Content </b> (Click to expand)</summary>

- [Shrinking the Database](#shrinking-the-database)
- [Data Compression](#data-compression)
- [Index Optimization](#index-optimization)
- [Partitioning Tables](#partitioning-tables)

</details>

## Shrinking the Database

> Shrinking is not routine maintenance. It can cause blocking, resource pressure, and index fragmentation, and files may immediately regrow. Measure allocated versus used space, preserve growth headroom, test and monitor the operation, and consult [Azure SQL Database file-space guidance](https://learn.microsoft.com/en-us/azure/azure-sql/database/file-space-manage) before proceeding. The following is an illustrative database-wide command, not a default recommendation:

   ```sql
   DBCC SHRINKDATABASE (YourDatabaseName, 10);
   ```

   To check for blocking operations that might prevent the shrinking process from completing:

   ```sql
   SELECT blocking_session_id, wait_type, wait_time, wait_resource
   FROM sys.dm_exec_requests
   WHERE blocking_session_id <> 0;
   ```

## Data Compression

> Evaluate `PAGE` or `ROW` compression against workload, CPU, tier support, and allocated storage; savings and performance improvements are not guaranteed. For example:

   ```sql
   ALTER TABLE YourTableName REBUILD WITH (DATA_COMPRESSION = PAGE);
   ```

## Index Optimization

> Evaluate index maintenance using workload measurements rather than rebuilding all indexes on a fixed schedule. This example can be resource-intensive:

   ```sql
   ALTER INDEX ALL ON YourTableName REBUILD;
   ```

## Partitioning Tables

> Partitioning can help manage large tables when justified by the workload. The following only creates a partition function; a complete design also requires a partition scheme and a suitable table or index:

   ```sql
   CREATE PARTITION FUNCTION MyPartitionFunction (datetime) AS RANGE LEFT FOR VALUES ('2023-01-01', '2024-01-01');
   ```

<!-- START BADGE -->
<div align="center">
  <img src="https://img.shields.io/badge/Total%20views-31-limegreen" alt="Total views">
  <p>Refresh Date: 2025-07-16</p>
</div>
<!-- END BADGE -->
