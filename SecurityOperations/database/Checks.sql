-- Security Operations verification queries
-- Sprint 1 - Database checks

use SecurityOperationsDB;
go


-- 1. check the number of rows in each table

select count(*) as AssetRows from Asset;
select count(*) as VulnerabilityRows from Vulnerability;
select count(*) as AnalystRows from Analyst;
select count(*) as FindingRows from Finding;
select count(*) as IncidentRows from Incident;
select count(*) as IncidentActionRows from IncidentAction;
select count(*) as RemediationTaskRows from RemediationTask;
go


-- 2. view the table data

select * from Asset;
select * from Vulnerability;
select * from Analyst;
select * from Finding;
select * from Incident;
select * from IncidentAction;
select * from RemediationTask;
go


-- 3. check the Asset and Vulnerability relationship through Finding

select Finding.FindingID, Asset.AssetName, Vulnerability.CVECode,
       Vulnerability.Severity, Finding.Status
from Finding
inner join Asset on Finding.AssetID = Asset.AssetID
inner join Vulnerability on Finding.VulnerabilityID = Vulnerability.VulnerabilityID;
go


-- 4. check the Incident relationships

select Incident.IncidentID, Incident.Title, Analyst.AnalystName, Finding.FindingID
from Incident
inner join Finding on Incident.FindingID = Finding.FindingID
left join Analyst on Incident.AssignedAnalystID = Analyst.AnalystID;
go


-- 5. check the IncidentAction relationship

select IncidentAction.ActionID, Incident.Title, Analyst.AnalystName,
       IncidentAction.ActionType, IncidentAction.ActionAt
from IncidentAction
inner join Incident on IncidentAction.IncidentID = Incident.IncidentID
inner join Analyst on IncidentAction.AnalystID = Analyst.AnalystID;
go


-- 6. check the RemediationTask relationship

select RemediationTask.RemediationTaskID, Finding.FindingID,
       Incident.Title, RemediationTask.Status
from RemediationTask
inner join Finding on RemediationTask.FindingID = Finding.FindingID
left join Incident on RemediationTask.IncidentID = Incident.IncidentID;
go


-- 7. check duplicate Asset and Vulnerability combinations
-- This query should return no rows.

select AssetID, VulnerabilityID, count(*) as DuplicateCount
from Finding
group by AssetID, VulnerabilityID
having count(*) > 1;
go


-- 8. check records with invalid foreign-key references
-- Foreign-key constraints should prevent these records.

select Finding.FindingID
from Finding
left join Asset on Finding.AssetID = Asset.AssetID
left join Vulnerability on Finding.VulnerabilityID = Vulnerability.VulnerabilityID
where Asset.AssetID is null or Vulnerability.VulnerabilityID is null;
go


-- 9. check default values using rollback

begin transaction;

insert into Finding (AssetID, VulnerabilityID)
values (1, 5);

select FindingID, Status
from Finding
where AssetID = 1 and VulnerabilityID = 5;

rollback transaction;
go


-- 10. constraint test examples
-- Uncomment one statement at a time to verify that SQL Server rejects invalid data.

-- duplicate asset-vulnerability combination
-- insert into Finding (AssetID, VulnerabilityID) values (1, 1);

-- invalid asset criticality
-- insert into Asset (AssetName, AssetType, Hostname, Environment, Criticality, OwnerName)
-- values ('Invalid Asset', 'Server', 'invalid-host', 'Production', 'Urgent', 'SOC');

-- invalid vulnerability severity
-- insert into Vulnerability (Title, Description, Severity, CVSSScore)
-- values ('Invalid Vulnerability', 'Test record', 'Urgent', 8.0);

-- invalid incident status
-- insert into Incident (FindingID, Title, Description, Priority, Status)
-- values (1, 'Invalid Incident', 'Test record', 'High', 'Pending');
go


-- 11. final row count check

select count(*) as AssetRows from Asset;
select count(*) as VulnerabilityRows from Vulnerability;
select count(*) as AnalystRows from Analyst;
select count(*) as FindingRows from Finding;
select count(*) as IncidentRows from Incident;
select count(*) as IncidentActionRows from IncidentAction;
select count(*) as RemediationTaskRows from RemediationTask;
go
