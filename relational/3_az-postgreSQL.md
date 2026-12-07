# Azure Database for PostgreSQL: <br/> Freeing Up Unused Space - Overview 

Costa Rica

[![GitHub](https://img.shields.io/badge/--181717?logo=github&logoColor=ffffff)](https://github.com/) [Cloud2BR OSS - Learning Hub](https://github.com/Cloud2BR-MSFTLearningHub)

Last updated: 2025-07-16

----------

> For Azure Database for PostgreSQL flexible server, consider the following approaches after measuring the workload and testing recovery:

> Standard `VACUUM` makes dead-tuple space reusable within the database but does not necessarily return it to the operating system. `VACUUM FULL` rewrites a table and requires an exclusive lock; see [autovacuum guidance](https://learn.microsoft.com/en-us/azure/postgresql/troubleshoot/how-to-autovacuum-tuning). Reclaiming database space does not decrease provisioned server storage, which [cannot be scaled down](https://learn.microsoft.com/en-us/azure/postgresql/scale/how-to-scale-storage-size).

<details>
<summary><b>Table of Content </b> (Click to expand)</summary>

- [Partitioning Tables](#partitioning-tables)
- [Index Optimization](#index-optimization)
- [Archiving Old Data](#archiving-old-data)

</details>

## Partitioning Tables

> Use PostgreSQL's native partitioning features to manage large tables:

 ```sql
 CREATE TABLE measurement_y2023m01 PARTITION OF measurement FOR VALUES FROM ('2023-01-01') TO ('2023-02-01');
 ```

## Index Optimization

> Evaluate reindexing only when measurements justify it; consider locking, disk headroom, and the supported PostgreSQL version. For example:

 ```sql
 REINDEX TABLE YourTableName;
 ```

## Archiving Old Data

> Move old data to an archive database using PostgreSQL's built-in tools or third-party solutions.

<!-- START BADGE -->
<div align="center">
  <img src="https://img.shields.io/badge/Total%20views-31-limegreen" alt="Total views">
  <p>Refresh Date: 2025-07-16</p>
</div>
<!-- END BADGE -->
