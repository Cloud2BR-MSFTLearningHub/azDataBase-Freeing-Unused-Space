# Azure Database for MySQL: <br/> Freeing Up Unused Space - Overview 

Costa Rica

[![GitHub](https://img.shields.io/badge/--181717?logo=github&logoColor=ffffff)](https://github.com/) [Cloud2BR OSS - Learning Hub](https://github.com/Cloud2BR-MSFTLearningHub)

Last updated: 2025-07-16

----------

> To optimize Azure Database for MySQL, you can:

> Deleting or reorganizing data does not reduce provisioned flexible-server storage, which [cannot be decreased](https://learn.microsoft.com/en-us/azure/mysql/flexible-server/concepts-limitations). Test maintenance, locking, temporary disk requirements, and recovery before running it.

<details>
<summary><b>Table of Content </b> (Click to expand)</summary>

- [Data Compression](#data-compression)
- [Index Optimization](#index-optimization)
- [Cleaning Up Unused Data](#cleaning-up-unused-data)

</details>

## Data Compression

> Evaluate MySQL compression against engine and version support and the workload; savings are not guaranteed:

 ```sql
 ALTER TABLE YourTableName ROW_FORMAT=COMPRESSED;
 ```

## Index Optimization

> Consider `OPTIMIZE TABLE` only when justified by measured table and workload behavior; it can rebuild data and consume resources:

```sql
OPTIMIZE TABLE YourTableName;
```

## Cleaning Up Unused Data

> Regularly delete or archive obsolete data to maintain database efficiency.

<!-- START BADGE -->
<div align="center">
  <img src="https://img.shields.io/badge/Total%20views-31-limegreen" alt="Total views">
  <p>Refresh Date: 2025-07-16</p>
</div>
<!-- END BADGE -->
