-- Security Operations sample data
-- Sprint 1 - Sample records

use SecurityOperationsDB;
go


-- 1. Asset data

insert into Asset (AssetName, AssetType, Hostname, IPAddress, Environment, Criticality, OwnerName)
values
(N'Customer Portal Server', N'Application Server', N'portal-prod-01', '10.10.1.10', N'Production', N'Critical', N'Application Team'),
(N'Payment Database', N'Database Server', N'payment-db-01', '10.10.1.20', N'Production', N'Critical', N'Database Team'),
(N'Employee Laptop 014', N'Endpoint', N'employee-lt-014', '10.10.2.14', N'Production', N'Medium', N'IT Support'),
(N'Development API Server', N'Application Server', N'api-dev-01', '10.10.3.10', N'Development', N'Low', N'Development Team'),
(N'Corporate File Server', N'File Server', N'file-srv-01', '10.10.1.30', N'Production', N'High', N'Infrastructure Team');
go


-- 2. Vulnerability data

insert into Vulnerability (CVECode, Title, Description, Severity, CVSSScore, PublishedDate)
values
(N'CVE-2025-10001', N'Remote Code Execution', N'Remote code execution vulnerability in an exposed service.', N'Critical', 9.8, '2025-02-10'),
(N'CVE-2025-10002', N'SQL Injection', N'Improper input validation may allow SQL injection.', N'High', 8.1, '2025-03-15'),
(N'CVE-2025-10003', N'Privilege Escalation', N'Local users may gain elevated privileges.', N'High', 7.8, '2025-04-12'),
(N'CVE-2025-10004', N'Information Disclosure', N'Sensitive information may be exposed through an error response.', N'Medium', 5.4, '2025-05-20'),
(N'CVE-2025-10005', N'Outdated TLS Configuration', N'An outdated TLS configuration permits weak protocol negotiation.', N'Low', 3.1, '2025-06-05');
go


-- 3. Analyst data

insert into Analyst (AnalystName, Email, Role, IsActive)
values
(N'Asha Kumar', N'asha.kumar@soc.local', N'Senior SOC Analyst', 1),
(N'Rahul Menon', N'rahul.menon@soc.local', N'SOC Analyst', 1),
(N'Priya Sharma', N'priya.sharma@soc.local', N'Incident Responder', 1),
(N'Karthik Raj', N'karthik.raj@soc.local', N'Vulnerability Analyst', 1),
(N'Meera Nair', N'meera.nair@soc.local', N'SOC Analyst', 1);
go


-- 4. Finding data
-- Fifteen asset-vulnerability combinations are inserted.

insert into Finding (AssetID, VulnerabilityID, DetectedAt, Status)
values
(1, 1, '2026-12-01 09:00:00', N'Open'),
(1, 2, '2026-12-01 09:10:00', N'Open'),
(1, 3, '2026-12-01 09:20:00', N'In Progress'),
(2, 1, '2026-12-02 10:00:00', N'Open'),
(2, 2, '2026-12-02 10:10:00', N'Open'),
(2, 4, '2026-12-02 10:20:00', N'Open'),
(3, 2, '2026-12-03 11:00:00', N'Open'),
(3, 3, '2026-12-03 11:10:00', N'Remediated'),
(3, 5, '2026-12-03 11:20:00', N'Open'),
(4, 3, '2026-12-04 12:00:00', N'Open'),
(4, 4, '2026-12-04 12:10:00', N'Accepted'),
(4, 5, '2026-12-04 12:20:00', N'Open'),
(5, 1, '2026-12-05 13:00:00', N'Open'),
(5, 3, '2026-12-05 13:10:00', N'In Progress'),
(5, 4, '2026-12-05 13:20:00', N'Open');
go


-- 5. Incident data

insert into Incident (FindingID, AssignedAnalystID, Title, Description, Priority, Status, CreatedAt, AcknowledgedAt)
values
(1, 1, N'Critical portal server exposure', N'Critical vulnerability detected on the customer portal server.', N'Critical', N'Investigating', '2026-12-10 09:00:00', '2026-12-10 09:05:00'),
(4, 2, N'Payment database vulnerability', N'High-risk vulnerability detected on the payment database.', N'Critical', N'New', '2026-12-10 10:00:00', NULL),
(5, 3, N'Payment SQL injection finding', N'SQL injection finding requires investigation.', N'High', N'Investigating', '2026-12-11 11:00:00', '2026-12-11 11:08:00'),
(7, 4, N'Endpoint security finding', N'Endpoint vulnerability requires remediation.', N'Medium', N'Resolved', '2026-12-12 12:00:00', '2026-12-12 12:10:00'),
(13, 1, N'File server critical exposure', N'Critical vulnerability detected on the corporate file server.', N'Critical', N'Escalated', '2026-12-13 08:00:00', NULL);
go


-- 6. IncidentAction data

insert into IncidentAction (IncidentID, AnalystID, ActionType, ActionDescription, ActionAt)
values
(1, 1, N'Investigation', N'Initial investigation started and affected service identified.', '2026-12-10 09:06:00'),
(2, 2, N'Created', N'Incident recorded and assigned for review.', '2026-12-10 10:01:00'),
(3, 3, N'Analysis', N'Application input validation reviewed.', '2026-12-11 11:10:00'),
(4, 4, N'Remediation', N'Patch applied and verification completed.', '2026-12-12 13:00:00'),
(5, 1, N'Escalation', N'Incident escalated for immediate attention.', '2026-12-13 08:16:00');
go


-- 7. RemediationTask data

insert into RemediationTask (FindingID, IncidentID, AssignedAnalystID, TaskDescription, Status, CreatedAt, DueDate, CompletedAt)
values
(1, 1, 1, N'Apply the vendor security patch to the portal server.', N'Open', '2026-12-10 09:10:00', '2026-12-30', NULL),
(4, 2, 2, N'Patch the payment database server.', N'In Progress', '2026-12-10 10:10:00', '2026-12-29', NULL),
(5, 3, 3, N'Correct unsafe query construction in the payment application.', N'Open', '2026-12-11 11:15:00', '2026-12-31', NULL),
(7, 4, 4, N'Update endpoint software and verify the security configuration.', N'Completed', '2026-12-12 12:15:00', '2026-12-20', '2026-12-12 13:00:00'),
(13, 5, 1, N'Apply the critical patch to the corporate file server.', N'Open', '2026-12-13 08:20:00', '2026-12-28', NULL);
go
