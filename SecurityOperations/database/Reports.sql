-- Security Operations reporting queries
-- Sprint 1 - Reports R1, R2 and R3

use SecurityOperationsDB;
go


-- 1. create a view for open findings with calculated risk score
-- Severity and asset criticality are mapped from 1 to 4.
-- RiskScore = SeverityRank * CriticalityRank.

create or alter view vw_open_findings_by_severity
as
select Finding.FindingID,
       Asset.AssetID,
       Asset.AssetName,
       Asset.Criticality,
       Vulnerability.VulnerabilityID,
       Vulnerability.CVECode,
       Vulnerability.Title as VulnerabilityTitle,
       Vulnerability.Severity,
       Finding.DetectedAt,
       Finding.Status,
       cast(
           case Vulnerability.Severity
               when 'Low' then 1
               when 'Medium' then 2
               when 'High' then 3
               when 'Critical' then 4
           end
           *
           case Asset.Criticality
               when 'Low' then 1
               when 'Medium' then 2
               when 'High' then 3
               when 'Critical' then 4
           end
       as int) as RiskScore
from Finding
inner join Asset on Finding.AssetID = Asset.AssetID
inner join Vulnerability on Finding.VulnerabilityID = Vulnerability.VulnerabilityID
where Finding.Status in ('Open', 'In Progress');
go


-- 2. R1 - open findings by severity

select Severity, count(*) as OpenFindingCount
from vw_open_findings_by_severity
group by Severity
order by
    case Severity
        when 'Critical' then 1
        when 'High' then 2
        when 'Medium' then 3
        when 'Low' then 4
    end;
go


-- 3. R2 - ten riskiest assets

select top 10 AssetID,
       AssetName,
       Criticality,
       count(*) as OpenFindingCount,
       max(RiskScore) as HighestRiskScore
from vw_open_findings_by_severity
group by AssetID, AssetName, Criticality
order by max(RiskScore) desc, count(*) desc, AssetName;
go


-- 4. R3 - number of open incidents per analyst

select Analyst.AnalystID,
       Analyst.AnalystName,
       count(Incident.IncidentID) as OpenIncidentCount
from Analyst
left join Incident
    on Analyst.AnalystID = Incident.AssignedAnalystID
    and Incident.Status in ('New', 'Investigating', 'Escalated')
group by Analyst.AnalystID, Analyst.AnalystName
order by OpenIncidentCount desc, Analyst.AnalystName;
go
