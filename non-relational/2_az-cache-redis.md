# Azure Cache for Redis: <br/> Freeing Up Unused Space - Overview 

> **Azure Cache for Redis retirement:** Enterprise and Enterprise Flash retire March 31, 2027; Basic, Standard, and Premium retire September 30, 2028. Plan migration to Azure Managed Redis and check tier-specific requirements in [Microsoft's retirement FAQ](https://learn.microsoft.com/en-us/azure/azure-cache-for-redis/retirement-faq).


Costa Rica

[![GitHub](https://img.shields.io/badge/--181717?logo=github&logoColor=ffffff)](https://github.com/) [Cloud2BR OSS - Learning Hub](https://github.com/Cloud2BR-MSFTLearningHub)

Last updated: 2025-07-16

----------

> An in-memory data store for caching and real-time analytics.

<details>
<summary><b>Table of Content </b> (Click to expand)</summary>

- [Data Eviction Policies](#data-eviction-policies)
- [Monitoring and Maintenance](#monitoring-and-maintenance)

</details>

## Data Eviction Policies

> Select an eviction policy based on whether keys can safely be evicted. `allkeys-lru` can evict any key, including keys without a TTL. Configure the supported setting for your tier; review [memory management guidance](https://learn.microsoft.com/en-us/azure/azure-cache-for-redis/cache-best-practices-memory-management). Example setting:

 ```
 maxmemory-policy allkeys-lru
 ```

## Monitoring and Maintenance

> Use Azure Monitor to alert on supported metrics such as used memory and evicted keys, and monitor cache misses and backing-service load. Metric names, dimensions, and availability vary by resource type and tier; consult the [Azure Cache for Redis metric reference](https://learn.microsoft.com/en-us/azure/azure-monitor/reference/supported-metrics/microsoft-cache-redis-metrics) or the separate [Azure Managed Redis metric reference](https://learn.microsoft.com/en-us/azure/redis/monitor-cache-reference).

<!-- START BADGE -->
<div align="center">
  <img src="https://img.shields.io/badge/Total%20views-31-limegreen" alt="Total views">
  <p>Refresh Date: 2025-07-16</p>
</div>
<!-- END BADGE -->
