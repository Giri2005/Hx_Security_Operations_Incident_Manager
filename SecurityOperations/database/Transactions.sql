-- Security Operations multi-table transaction examples
-- Sprint 1 - COMMIT and ROLLBACK
-- Run this script once on the sample database.

use SecurityOperationsDB;
go


-- 1. multi-table transaction with COMMIT
-- Adds an incident action and a remediation task together.

begin transaction;

insert into IncidentAction (IncidentID, AnalystID, ActionType, ActionDescription)
values (1, 1, N'Transaction Demo', N'Action recorded as part of a multi-table transaction.');

insert into RemediationTask (FindingID, IncidentID, AssignedAnalystID, TaskDescription, Status, DueDate)
values (1, 1, 1, N'Review the patch deployment after the incident action.', N'Open', '2027-01-10');

commit transaction;
go


-- 2. multi-table transaction with ROLLBACK
-- The two test records below should not remain in the database.

begin transaction;

insert into IncidentAction (IncidentID, AnalystID, ActionType, ActionDescription)
values (2, 2, N'Rollback Demo', N'Test action that will be rolled back.');

insert into RemediationTask (FindingID, IncidentID, AssignedAnalystID, TaskDescription, Status, DueDate)
values (4, 2, 2, N'Test remediation task that will be rolled back.', N'Open', '2027-01-11');

select * from IncidentAction where ActionType = N'Rollback Demo';
select * from RemediationTask where TaskDescription = N'Test remediation task that will be rolled back.';

rollback transaction;
go


-- 3. verify the rollback test records were removed

select * from IncidentAction where ActionType = N'Rollback Demo';
select * from RemediationTask where TaskDescription = N'Test remediation task that will be rolled back.';
go
