USE ITSM;
GO

INSERT INTO dbo.TicketCategories (Name)
SELECT Source.Name
FROM (
	VALUES
		(N'Hardware'),
		(N'Software'),
		(N'Network'),
		(N'Access Management'),
		(N'Email'),
		(N'Security'),
		(N'Printing'),
		(N'Other')
) AS Source (Name)
WHERE NOT EXISTS (
	SELECT 1
	FROM dbo.TicketCategories AS Target
	WHERE Target.Name = Source.Name
);