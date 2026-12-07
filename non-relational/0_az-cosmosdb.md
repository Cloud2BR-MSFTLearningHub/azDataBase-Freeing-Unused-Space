# Azure Cosmos DB: <br/> Freeing Up Unused Space - Overview 

Costa Rica

[![GitHub](https://img.shields.io/badge/--181717?logo=github&logoColor=ffffff)](https://github.com/) [Cloud2BR OSS - Learning Hub](https://github.com/Cloud2BR-MSFTLearningHub)

Last updated: 2025-07-16

----------

> A globally distributed, multi-model database service.

<details>
<summary><b>Table of Content </b> (Click to expand)</summary>

- [Partitioning](#partitioning)
- [Index Optimization](#index-optimization)
- [Archiving Old Data](#archiving-old-data)

</details>

## Partitioning

> Use automatic partitioning to manage large datasets. Cosmos DB automatically partitions data based on the partition key you define. Ensure your partition key is chosen to evenly distribute data.

## Index Optimization

> For the API for NoSQL, evaluate indexing policies against query needs, storage, and request-unit consumption. The following example retains the default wildcard inclusion and does not by itself demonstrate a reduction in indexed data:

 ```json
 {
   "indexingMode": "consistent",
   "automatic": true,
   "includedPaths": [
     { "path": "/*" }
   ],
   "excludedPaths": [
     { "path": "/\"_etag\"/?" }
   ]
 }
 ```

## Archiving Old Data

> Evaluate archival and TTL against retention and recovery requirements. A copy operation alone does not remove source data; verify the archive before any deletion. See [time to live](https://learn.microsoft.com/en-us/azure/cosmos-db/nosql/time-to-live).

<!-- START BADGE -->
<div align="center">
  <img src="https://img.shields.io/badge/Total%20views-31-limegreen" alt="Total views">
  <p>Refresh Date: 2025-07-16</p>
</div>
<!-- END BADGE -->
