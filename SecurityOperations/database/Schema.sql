-- Security Operations database
-- Sprint 1 - Database schema
-- DDL commands

create database SecurityOperationsDB;
go

use SecurityOperationsDB;
go


-- 1. Asset table

create table Asset
(
    AssetID int identity(1,1) primary key,
    AssetName nvarchar(100) not null,
    AssetType nvarchar(50) not null,
    Hostname nvarchar(100) unique not null,
    IPAddress varchar(45) null,
    Environment nvarchar(30) not null,
    Criticality nvarchar(20) not null,
    OwnerName nvarchar(100) not null,
    CreatedAt datetime2 not null default sysdatetime(),

    constraint ck_asset_criticality
    check (Criticality in ('Low', 'Medium', 'High', 'Critical')),

    constraint ck_asset_environment
    check (Environment in ('Development', 'Testing', 'Staging', 'Production'))
);
go


-- 2. Vulnerability table

create table Vulnerability
(
    VulnerabilityID int identity(1,1) primary key,
    CVECode nvarchar(30) unique null,
    Title nvarchar(150) not null,
    Description nvarchar(500) not null,
    Severity nvarchar(20) not null,
    CVSSScore decimal(3,1) not null,
    PublishedDate date null,

    constraint ck_vulnerability_severity
    check (Severity in ('Low', 'Medium', 'High', 'Critical')),

    constraint ck_vulnerability_cvss
    check (CVSSScore between 0.0 and 10.0)
);
go


-- 3. Analyst table

create table Analyst
(
    AnalystID int identity(1,1) primary key,
    AnalystName nvarchar(100) not null,
    Email nvarchar(120) unique not null,
    Role nvarchar(50) not null,
    IsActive bit not null default 1
);
go


-- 4. Finding table
-- This table links Asset and Vulnerability.

create table Finding
(
    FindingID int identity(1,1) primary key,
    AssetID int not null,
    VulnerabilityID int not null,
    DetectedAt datetime2 not null default sysdatetime(),
    Status nvarchar(20) not null default 'Open',

    constraint fk_finding_asset
    foreign key (AssetID) references Asset(AssetID),

    constraint fk_finding_vulnerability
    foreign key (VulnerabilityID) references Vulnerability(VulnerabilityID),

    constraint uq_finding_asset_vulnerability
    unique (AssetID, VulnerabilityID),

    constraint ck_finding_status
    check (Status in ('Open', 'In Progress', 'Remediated', 'Accepted'))
);
go


-- 5. Incident table

create table Incident
(
    IncidentID int identity(1,1) primary key,
    FindingID int not null,
    AssignedAnalystID int null,
    Title nvarchar(150) not null,
    Description nvarchar(500) not null,
    Priority nvarchar(20) not null,
    Status nvarchar(20) not null default 'New',
    CreatedAt datetime2 not null default sysdatetime(),
    AcknowledgedAt datetime2 null,
    ResolvedAt datetime2 null,
    ClosedAt datetime2 null,

    constraint fk_incident_finding
    foreign key (FindingID) references Finding(FindingID),

    constraint fk_incident_analyst
    foreign key (AssignedAnalystID) references Analyst(AnalystID),

    constraint ck_incident_priority
    check (Priority in ('Low', 'Medium', 'High', 'Critical')),

    constraint ck_incident_status
    check (Status in ('New', 'Investigating', 'Escalated', 'Resolved', 'Closed')),

    constraint ck_incident_acknowledged_time
    check (AcknowledgedAt is null or AcknowledgedAt >= CreatedAt)
);
go


-- 6. IncidentAction table

create table IncidentAction
(
    ActionID int identity(1,1) primary key,
    IncidentID int not null,
    AnalystID int not null,
    ActionType nvarchar(50) not null,
    ActionDescription nvarchar(500) not null,
    ActionAt datetime2 not null default sysdatetime(),

    constraint fk_incidentaction_incident
    foreign key (IncidentID) references Incident(IncidentID),

    constraint fk_incidentaction_analyst
    foreign key (AnalystID) references Analyst(AnalystID)
);
go


-- 7. RemediationTask table

create table RemediationTask
(
    RemediationTaskID int identity(1,1) primary key,
    FindingID int not null,
    IncidentID int null,
    AssignedAnalystID int null,
    TaskDescription nvarchar(500) not null,
    Status nvarchar(20) not null default 'Open',
    CreatedAt datetime2 not null default sysdatetime(),
    DueDate date null,
    CompletedAt datetime2 null,

    constraint fk_remediation_finding
    foreign key (FindingID) references Finding(FindingID),

    constraint fk_remediation_incident
    foreign key (IncidentID) references Incident(IncidentID),

    constraint fk_remediation_analyst
    foreign key (AssignedAnalystID) references Analyst(AnalystID),

    constraint ck_remediation_status
    check (Status in ('Open', 'In Progress', 'Completed', 'Cancelled')),

    constraint ck_remediation_completed_time
    check (CompletedAt is null or Status = 'Completed')
);
go


-- indexes used by common report filters and joins

create index ix_finding_status
on Finding(Status);
go

create index ix_incident_status_analyst
on Incident(Status, AssignedAnalystID);
go

create index ix_remediation_incident_status
on RemediationTask(IncidentID, Status);
go
