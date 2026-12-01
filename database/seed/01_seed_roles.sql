USE ITSM;
GO

INSERT INTO dbo.Roles (Name)
SELECT Source.Name
FROM (
	VALUES
		(N'Employee'),
		(N'Technician'),
		(N'Administrator')
) AS Source (Name)
WHERE NOT EXISTS (
	SELECT 1
	FROM dbo.Roles AS Target
	WHERE Target.Name = Source.Name
);