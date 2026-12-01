USE ITSM;
GO

INSERT INTO dbo.StatusCategories (Name)
SELECT Source.Name
FROM (
	VALUES
		(N'Open'),
		(N'In Progress'),
		(N'Pending'),
		(N'Resolved'),
		(N'Closed'),
		(N'Cancelled')
) AS Source (Name)
WHERE NOT EXISTS (
	SELECT 1
	FROM dbo.StatusCategories AS Target
	WHERE Target.Name = Source.Name
);