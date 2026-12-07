# Azure Managed Instance for Apache Cassandra: <br/> Freeing Up Unused Space - Overview 

Costa Rica

[![GitHub](https://img.shields.io/badge/--181717?logo=github&logoColor=ffffff)](https://github.com/) [Cloud2BR OSS - Learning Hub](https://github.com/Cloud2BR-MSFTLearningHub)

Last updated: 2025-07-16

----------

> A Managed Instance of Apache Cassandra.

<details>
<summary><b>Table of Content </b> (Click to expand)</summary>

- [Data Compression](#data-compression)
- [Index Optimization](#index-optimization)
- [Cleaning Up Unused Data](#cleaning-up-unused-data)

</details>

## Data Compression

> Use Cassandra's compression features. Enable compression on tables:

```sql
CREATE TABLE my_table (id UUID PRIMARY KEY, data TEXT) WITH compression = {'class': 'LZ4Compressor'};
```

## Index Optimization

> Evaluate index design and query patterns before performing maintenance. `REBUILD INDEX` is not a Cassandra CQL statement. For supported administrative commands and restrictions, see [DBA commands](https://learn.microsoft.com/en-us/azure/managed-instance-apache-cassandra/dba-commands) and [management operations](https://learn.microsoft.com/en-us/azure/managed-instance-apache-cassandra/management-operations). Do not run manual compaction outside the configured strategy.

## Cleaning Up Unused Data

> Regularly delete or archive obsolete data. Use TTL (Time to Live) to automatically delete old data.

```sql
CREATE TABLE my_table (id UUID PRIMARY KEY, data TEXT) WITH default_time_to_live = 86400;
```

The value 86400 sets a default TTL of one day in seconds. Expiration creates tombstones; physical reclamation depends on compaction and other service conditions and is not immediate.

```
86400 seconds = 24 hours = 1 day
```

> Choose TTL only after checking retention and recovery requirements. Other examples:

```
3600 seconds = 1 hour
604800 seconds = 7 days (1 week)
```

<!-- START BADGE -->
<div align="center">
  <img src="https://img.shields.io/badge/Total%20views-31-limegreen" alt="Total views">
  <p>Refresh Date: 2025-07-16</p>
</div>
<!-- END BADGE -->
