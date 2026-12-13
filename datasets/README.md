# 📊 Cloud Net Observability & Anomaly Datasets

This directory contains the structured datasets powering the Cloud Net platform and machine learning models.

---

### 1. `cloudnet_microservices_logs.csv`
- **Rows:** 6,000 live microservice logs.
- **Columns:**
  - `timestamp`: Wall-clock ingestion time.
  - `service`: Monitored service (`web-store`, `auth-dotnet`, `email-api-py`, `ad-server`, `email-queue-processor`, `web-store-mongo`).
  - `datacenter`: AWS/GCP region (`us-east-1`, `us-west-2`, `eu-central-1`).
  - `host`: Kubernetes GKE worker node hostname.
  - `level`: Log severity (`INFO`, `WARN`, `ERROR`).
  - `http_status`: HTTP response status code (`200`, `408`, `500`, `504`).
  - `block_id`: Distributed storage block ID.
  - `event_id`: Structural template signature.
  - `message`: Full log message payload.
  - `is_anomaly`: Ground truth label (`0 = Normal`, `1 = Anomaly`).
  - `root_cause`: Fault category (`Normal`, `Metadata desync`, `Network I/O`, `Under-replication`).

---

### 2. `hdfs_event_templates.csv`
- **Content:** The structural templates extracted from unstructured logs using the Drain log parsing algorithm.

---

### 3. `event_matrix_sample.csv`
- **Rows:** 5,000 parsed block transactions.
- **Columns:** Event frequencies ($E_1-E_{46}$) and ground-truth `Label` column.
