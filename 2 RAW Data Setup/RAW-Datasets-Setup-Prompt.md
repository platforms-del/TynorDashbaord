# RAW Datasets Setup Prompt

## 🎯 Quick Setup Prompt

Copy and paste this prompt to your AI assistant to create the 4 RAW datasets in a new BigQuery project:

```
Create 4 BigQuery datasets with the following naming convention:
1) RAW_Meta
2) RAW_GoogleAds
3) RAW_GoogleAnalytics
4) RAW_ShoppingBackend

Use BigQuery MCP to create these datasets with:
- Location: US region
- Standard BigQuery configuration
- Default Time Travel retention (7 days)

Verify all datasets are created successfully and provide their details.
```

## 📋 Detailed Setup Instructions

### Prerequisites
- BigQuery MCP server configured and connected
- Access to the target Google Cloud project
- BigQuery Admin or Dataset Creator permissions

### Dataset Specifications

All datasets will be created with:
- **Location:** `US` (multi-region)
- **Time Travel:** 7 days (default)
- **Access Controls:** Project-level default permissions

### SQL Commands (Alternative Method)

If you prefer to create datasets manually via BigQuery Console or `bq` CLI:

```sql
-- Create RAW_Meta dataset
CREATE SCHEMA IF NOT EXISTS `PROJECT_ID.RAW_Meta` 
OPTIONS(location='us');

-- Create RAW_GoogleAds dataset
CREATE SCHEMA IF NOT EXISTS `PROJECT_ID.RAW_GoogleAds` 
OPTIONS(location='us');

-- Create RAW_GoogleAnalytics dataset
CREATE SCHEMA IF NOT EXISTS `PROJECT_ID.RAW_GoogleAnalytics` 
OPTIONS(location='us');

-- Create RAW_ShoppingBackend dataset
CREATE SCHEMA IF NOT EXISTS `PROJECT_ID.RAW_ShoppingBackend` 
OPTIONS(location='us');
```

**Note:** Replace `PROJECT_ID` with your actual Google Cloud project ID.

### Using BigQuery MCP

If using BigQuery MCP, the assistant will execute:
```python
mcp_bigquery-PROJECT_execute_sql(sql="CREATE SCHEMA IF NOT EXISTS `project-id.RAW_Meta` OPTIONS(location='us')")
```

## 🔍 Verification

After creation, verify datasets using:

```sql
-- List all datasets
SELECT schema_name 
FROM `PROJECT_ID.INFORMATION_SCHEMA.SCHEMATA`
WHERE schema_name LIKE 'RAW_%'
ORDER BY schema_name;
```

Or via MCP:
```
mcp_bigquery-PROJECT_list_dataset_ids()
```

## 📊 Expected Results

After successful creation, you should see:

| Dataset Name | Location | Full ID |
|-------------|----------|---------|
| RAW_Meta | US | PROJECT_ID:RAW_Meta |
| RAW_GoogleAds | US | PROJECT_ID:RAW_GoogleAds |
| RAW_GoogleAnalytics | US | PROJECT_ID:RAW_GoogleAnalytics |
| RAW_ShoppingBackend | US | PROJECT_ID:RAW_ShoppingBackend |

---

## ⏰ Understanding BigQuery Time Travel

### What is Time Travel?

**Time Travel** is a BigQuery feature that allows you to query historical versions of your data. It's like having a "time machine" for your tables.

### Time Travel: 7 Days (Default)

The **7 days** setting means:
- ✅ You can query data as it existed up to **7 days ago**
- ✅ You can restore tables that were accidentally deleted (within 7 days)
- ✅ You can recover from data corruption or accidental updates
- ✅ Historical snapshots are automatically maintained by BigQuery

### How It Works

1. **Automatic Snapshots:** BigQuery automatically creates point-in-time snapshots of your data
2. **Query Historical Data:** Use `FOR SYSTEM_TIME AS OF` clause to query past versions
3. **Restore Capability:** Restore tables to a previous state within the retention period

### Example Use Cases

#### 1. Query Historical Data
```sql
-- Query table as it existed 2 days ago
SELECT * 
FROM `project.dataset.table`
FOR SYSTEM_TIME AS OF TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 2 DAY);
```

#### 2. Restore Deleted Table
```sql
-- Restore a table that was deleted yesterday
CREATE TABLE `project.dataset.table_restored`
AS SELECT * 
FROM `project.dataset.table`
FOR SYSTEM_TIME AS OF TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 1 DAY);
```

#### 3. Compare Current vs Historical
```sql
-- Compare current data with data from 3 days ago
WITH current_data AS (
  SELECT * FROM `project.dataset.table`
),
historical_data AS (
  SELECT * 
  FROM `project.dataset.table`
  FOR SYSTEM_TIME AS OF TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 3 DAY)
)
SELECT 
  c.id,
  c.value AS current_value,
  h.value AS historical_value,
  c.value - h.value AS difference
FROM current_data c
LEFT JOIN historical_data h ON c.id = h.id;
```

### Time Travel Retention Options

| Retention Period | Use Case | Cost Impact |
|-----------------|----------|-------------|
| **7 days (default)** | Standard data protection | Included in standard storage |
| **Extended (up to 7 days)** | Same as default | No additional cost |
| **Cannot exceed 7 days** | Maximum retention limit | N/A |

### Important Notes

⚠️ **Limitations:**
- Maximum retention is **7 days** (cannot be extended)
- Time Travel data counts toward your storage quota
- Only available for tables, not views or external tables
- Snapshots are automatically deleted after 7 days

✅ **Benefits:**
- No additional setup required (enabled by default)
- Automatic snapshot management
- No performance impact on regular queries
- Free for the first 7 days of retention

### When to Use Time Travel

**Use Time Travel when:**
- ✅ You need to recover from accidental data deletion
- ✅ You want to audit data changes over time
- ✅ You need to restore a table to a previous state
- ✅ You're investigating data quality issues
- ✅ You want to compare current vs historical data

**Don't rely on Time Travel for:**
- ❌ Long-term data archival (use backups instead)
- ❌ Compliance requirements beyond 7 days
- ❌ Disaster recovery (use proper backup strategies)

### Cost Considerations

- **First 7 days:** Included in standard BigQuery storage pricing
- **No additional charges** for Time Travel within the 7-day window
- **Storage costs** apply to both current and historical data
- **Query costs** are the same whether querying current or historical data

---

## 📝 Setup Checklist

- [ ] BigQuery MCP server configured for target project
- [ ] Verified project ID and permissions
- [ ] Created RAW_Meta dataset
- [ ] Created RAW_GoogleAds dataset
- [ ] Created RAW_GoogleAnalytics dataset
- [ ] Created RAW_ShoppingBackend dataset
- [ ] Verified all datasets appear in BigQuery Console
- [ ] Confirmed Time Travel is enabled (7 days default)
- [ ] Tested dataset access permissions

---

## 🔗 Related Documentation

- [BigQuery Time Travel Documentation](https://cloud.google.com/bigquery/docs/time-travel)
- [BigQuery Dataset Creation Guide](https://cloud.google.com/bigquery/docs/datasets)
- [BigQuery MCP Setup Guide](../1%20BQ%20MCP/BQ-MCP-Setup-Guide.md)

---

**Last Updated:** December 2024  
**Tested On:** BigQuery MCP, Cursor IDE

