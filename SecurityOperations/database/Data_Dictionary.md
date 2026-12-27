# Security Operations Data Dictionary

This document describes the columns used in the seven tables of `SecurityOperationsDB`.

**Note:** `IDENTITY(1,1)` means SQL Server generates the next numeric ID automatically. `PK`, `FK` and `UK` mean primary key, foreign key and unique key.

## 1. Asset

Stores IT asset information.

| Column | SQL Server data type | Key / rule | Description |
|---|---|---|---|
| AssetID | `INT IDENTITY(1,1)` | PK | Unique asset ID. |
| AssetName | `NVARCHAR(100)` | NOT NULL | Display name of the asset. |
| AssetType | `NVARCHAR(50)` | NOT NULL | Type of asset. |
| Hostname | `NVARCHAR(100)` | UNIQUE, NOT NULL | Unique host name. |
| IPAddress | `VARCHAR(45)` | NULL allowed | IPv4 or IPv6 address. |
| Environment | `NVARCHAR(30)` | NOT NULL, CHECK | Development, Testing, Staging or Production. |
| Criticality | `NVARCHAR(20)` | NOT NULL, CHECK | Low, Medium, High or Critical. |
| OwnerName | `NVARCHAR(100)` | NOT NULL | Responsible team or owner. |
| CreatedAt | `DATETIME2` | DEFAULT | Record creation time. |

## 2. Vulnerability

Stores vulnerability information.

| Column | SQL Server data type | Key / rule | Description |
|---|---|---|---|
| VulnerabilityID | `INT IDENTITY(1,1)` | PK | Unique vulnerability ID. |
| CVECode | `NVARCHAR(30)` | UNIQUE, NULL allowed | CVE identifier, when available. |
| Title | `NVARCHAR(150)` | NOT NULL | Vulnerability title. |
| Description | `NVARCHAR(500)` | NOT NULL | Vulnerability details. |
| Severity | `NVARCHAR(20)` | NOT NULL, CHECK | Low, Medium, High or Critical. |
| CVSSScore | `DECIMAL(3,1)` | NOT NULL, CHECK | Score between 0.0 and 10.0. |
| PublishedDate | `DATE` | NULL allowed | Date published. |

## 3. Analyst

Stores SOC analyst details.

| Column | SQL Server data type | Key / rule | Description |
|---|---|---|---|
| AnalystID | `INT IDENTITY(1,1)` | PK | Unique analyst ID. |
| AnalystName | `NVARCHAR(100)` | NOT NULL | Analyst name. |
| Email | `NVARCHAR(120)` | UNIQUE, NOT NULL | Analyst email. |
| Role | `NVARCHAR(50)` | NOT NULL | Analyst role. |
| IsActive | `BIT` | DEFAULT 1 | Indicates whether the analyst is active. |

## 4. Finding

Links an asset to a vulnerability.

| Column | SQL Server data type | Key / rule | Description |
|---|---|---|---|
| FindingID | `INT IDENTITY(1,1)` | PK | Unique finding ID. |
| AssetID | `INT` | FK, NOT NULL | References `Asset.AssetID`. |
| VulnerabilityID | `INT` | FK, NOT NULL | References `Vulnerability.VulnerabilityID`. |
| DetectedAt | `DATETIME2` | DEFAULT | Detection time. |
| Status | `NVARCHAR(20)` | DEFAULT, CHECK | Open, In Progress, Remediated or Accepted. |

**Unique rule:** `(AssetID, VulnerabilityID)` prevents duplicate links for the same asset and vulnerability.

## 5. Incident

Stores security incidents.

| Column | SQL Server data type | Key / rule | Description |
|---|---|---|---|
| IncidentID | `INT IDENTITY(1,1)` | PK | Unique incident ID. |
| FindingID | `INT` | FK, NOT NULL | References `Finding.FindingID`. |
| AssignedAnalystID | `INT` | FK, NULL allowed | References `Analyst.AnalystID`. |
| Title | `NVARCHAR(150)` | NOT NULL | Incident title. |
| Description | `NVARCHAR(500)` | NOT NULL | Incident details. |
| Priority | `NVARCHAR(20)` | NOT NULL, CHECK | Low, Medium, High or Critical. |
| Status | `NVARCHAR(20)` | DEFAULT, CHECK | New, Investigating, Escalated, Resolved or Closed. |
| CreatedAt | `DATETIME2` | DEFAULT | Incident creation time. |
| AcknowledgedAt | `DATETIME2` | NULL allowed | Acknowledgement time. |
| ResolvedAt | `DATETIME2` | NULL allowed | Resolution time. |
| ClosedAt | `DATETIME2` | NULL allowed | Closure time. |

## 6. IncidentAction

Stores actions performed while handling incidents.

| Column | SQL Server data type | Key / rule | Description |
|---|---|---|---|
| ActionID | `INT IDENTITY(1,1)` | PK | Unique action ID. |
| IncidentID | `INT` | FK, NOT NULL | References `Incident.IncidentID`. |
| AnalystID | `INT` | FK, NOT NULL | References `Analyst.AnalystID`. |
| ActionType | `NVARCHAR(50)` | NOT NULL | Type of action. |
| ActionDescription | `NVARCHAR(500)` | NOT NULL | Details of the action. |
| ActionAt | `DATETIME2` | DEFAULT | Action timestamp. |

## 7. RemediationTask

Stores remediation tasks for findings.

| Column | SQL Server data type | Key / rule | Description |
|---|---|---|---|
| RemediationTaskID | `INT IDENTITY(1,1)` | PK | Unique remediation task ID. |
| FindingID | `INT` | FK, NOT NULL | References `Finding.FindingID`. |
| IncidentID | `INT` | FK, NULL allowed | References `Incident.IncidentID`. |
| AssignedAnalystID | `INT` | FK, NULL allowed | References `Analyst.AnalystID`. |
| TaskDescription | `NVARCHAR(500)` | NOT NULL | Remediation work description. |
| Status | `NVARCHAR(20)` | DEFAULT, CHECK | Open, In Progress, Completed or Cancelled. |
| CreatedAt | `DATETIME2` | DEFAULT | Task creation time. |
| DueDate | `DATE` | NULL allowed | Target completion date. |
| CompletedAt | `DATETIME2` | NULL allowed | Actual completion time. |

## 8. Relationship Reference

| Foreign-key column | References |
|---|---|
| `Finding.AssetID` | `Asset.AssetID` |
| `Finding.VulnerabilityID` | `Vulnerability.VulnerabilityID` |
| `Incident.FindingID` | `Finding.FindingID` |
| `Incident.AssignedAnalystID` | `Analyst.AnalystID` |
| `IncidentAction.IncidentID` | `Incident.IncidentID` |
| `IncidentAction.AnalystID` | `Analyst.AnalystID` |
| `RemediationTask.FindingID` | `Finding.FindingID` |
| `RemediationTask.IncidentID` | `Incident.IncidentID` |
| `RemediationTask.AssignedAnalystID` | `Analyst.AnalystID` |
