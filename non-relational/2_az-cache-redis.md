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

> Use eviction policies to manage memory usage. Configure eviction policies in Redis configuration:

 ```
 maxmemory-policy allkeys-lru
 ```

## Monitoring and Maintenance

> Regularly monitor and maintain cache performance. Use Azure Monitor to set up alerts and monitor performance metrics. Example:

 ```
 az monitor metrics alert create --name "HighMemoryUsage" --resource-group "MyResourceGroup" --scopes "/subscriptions/{subscription-id}/resourceGroups/{resource-group}/providers/Microsoft.Cache/Redis/{cache-name}" --condition "avg memory_usage_percentage > 80" --description "Alert when memory usage exceeds 80%"
 ```

<!-- START BADGE -->
<div align="center">
  <img src="https://img.shields.io/badge/Total%20views-31-limegreen" alt="Total views">
  <p>Refresh Date: 2025-07-16</p>
</div>
<!-- END BADGE -->
