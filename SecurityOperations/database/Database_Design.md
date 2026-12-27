# Security Operations Database Design

## 1. Project Overview

The Security Operations Incident and Vulnerability Manager is a console-based application for tracking IT assets, vulnerabilities, findings, incidents, analyst actions and remediation work.

The database is implemented using Microsoft SQL Server.

- Database name: `SecurityOperationsDB`
- DBMS: Microsoft SQL Server
- Required entities: 7
- Tables: 7

## 2. Database Objectives

The database is designed to:

- Store IT asset details and business criticality.
- Maintain vulnerability details and severity.
- Link vulnerabilities to affected assets through findings.
- Record incidents and analyst assignments.
- Maintain incident action history.
- Track remediation tasks and their status.
- Support security operations reports.

## 3. Entity Relationship Diagram

The editable Mermaid ER diagram is available here:

`../ER_Diagram/SecurityOperations_ER_Diagram.mmd`

## 4. Entities and Relationships

### Asset

Stores the IT assets managed by the organization. One asset can have multiple findings.

### Vulnerability

Stores vulnerability identifiers, descriptions, severity and CVSS scores. One vulnerability can affect multiple assets.

### Finding

Links one asset to one vulnerability. It resolves the many-to-many relationship between Asset and Vulnerability. A unique constraint prevents the same vulnerability from being linked twice to the same asset.

### Analyst

Stores SOC analyst details. An analyst can be assigned multiple incidents, incident actions and remediation tasks.

### Incident

Stores incidents raised for findings. Each incident refers to one finding and may be assigned to one analyst.

### IncidentAction

Stores the actions performed by analysts while handling incidents. Each action refers to one incident and one analyst.

### RemediationTask

Stores remediation work associated with a finding. A task may also be linked to an incident and assigned to an analyst.

## 5. Relationship Summary

| Parent table | Child table | Relationship | Foreign key |
|---|---|---|---|
| Asset | Finding | One-to-many | `Finding.AssetID` |
| Vulnerability | Finding | One-to-many | `Finding.VulnerabilityID` |
| Finding | Incident | One-to-many | `Incident.FindingID` |
| Analyst | Incident | One-to-many | `Incident.AssignedAnalystID` |
| Incident | IncidentAction | One-to-many | `IncidentAction.IncidentID` |
| Analyst | IncidentAction | One-to-many | `IncidentAction.AnalystID` |
| Finding | RemediationTask | One-to-many | `RemediationTask.FindingID` |
| Incident | RemediationTask | One-to-many, optional | `RemediationTask.IncidentID` |
| Analyst | RemediationTask | One-to-many, optional | `RemediationTask.AssignedAnalystID` |

## 6. Keys and Constraints

The database uses:

- Primary keys to uniquely identify rows.
- Foreign keys to maintain valid relationships.
- Unique constraints for asset hostnames, vulnerability CVE codes, analyst emails and the Asset–Vulnerability pair in Finding.
- NOT NULL constraints for mandatory values.
- DEFAULT constraints for creation timestamps and initial statuses.
- CHECK constraints for severity, criticality, status, priority, CVSS score and valid date relationships.

## 7. Risk Score

For the initial implementation, severity and asset criticality are mapped to numeric ranks:

| Level | Rank |
|---|---:|
| Low | 1 |
| Medium | 2 |
| High | 3 |
| Critical | 4 |

`RiskScore = SeverityRank * CriticalityRank`.

This gives a score from 1 to 16. The capstone brief requires risk to be based on severity and asset criticality but does not prescribe an exact formula. This multiplication method is an implementation assumption to confirm with the trainer if a formula has been specified separately.

## 8. Business Rule Implementation

- BR1 is enforced by the unique constraint on `(AssetID, VulnerabilityID)` in `Finding`.
- BR2 must be checked by the Python business logic before an incident is closed.
- BR3 must be checked by the Python business logic before assigning an open incident to an analyst.
- BR4 requires time-based checking and status escalation in the Python application/service logic. The database supports the `Escalated` incident status.

The last three rules are application-level rules; a basic table constraint cannot safely enforce the required cross-row and time-based behaviour by itself.

## 9. Indexes

Indexes are created for finding status, incident status/analyst assignment and remediation task incident/status lookups.

## 10. Implementation Order

Execute the database scripts in this order:

1. `Schema.sql`
2. `Feed.sql`
3. `Checks.sql`
4. `Reports.sql`
5. `Transactions.sql`

## 11. Sprint 1 Validation

Sprint 1 database validation includes:

- Confirming that all seven tables exist.
- Confirming primary-key and foreign-key relationships.
- Checking unique, default and check constraints.
- Confirming at least five records in each master table.
- Confirming at least fifteen Finding records.
- Executing reports R1, R2 and R3.
- Demonstrating a multi-table transaction with COMMIT and ROLLBACK.
