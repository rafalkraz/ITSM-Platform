USE ITSM;
GO

INSERT INTO dbo.AssetCategories (Name)
SELECT Source.Name
FROM (
	VALUES
		(N'Laptop'),
		(N'Desktop'),
		(N'Monitor'),
		(N'Smartphone'),
		(N'Printer'),
		(N'Docking Station'),
		(N'Network Device'),
		(N'Peripheral'),
		(N'Server')
) AS Source (Name)
WHERE NOT EXISTS (
	SELECT 1
	FROM dbo.AssetCategories AS Target
	WHERE Target.Name = Source.Name
);