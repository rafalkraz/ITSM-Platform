USE ITSM;
GO

INSERT INTO dbo.Departments (Name, Description)
SELECT Source.Name, Source.Description
FROM (
	VALUES
		(N'IT', N'Information Technology'),
		(N'HR', N'Human Resources'),
		(N'Finance', N'Finance and Accounting'),
		(N'Sales', N'Sales Department'),
		(N'Marketing', N'Marketing Department'),
		(N'Logistics', N'Logistics and Operations'),
		(N'Management', N'Company Management')
) AS Source (Name, Description)
WHERE NOT EXISTS (
	SELECT 1
	FROM dbo.Departments AS Target
	WHERE Target.Name = Source.Name
);