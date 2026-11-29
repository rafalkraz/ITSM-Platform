USE ITSM;
GO

CREATE TABLE dbo.AssetCategories (
	AssetCategoryId INT IDENTITY(1,1) NOT NULL,
	Name NVARCHAR(50) NOT NULL,

	CONSTRAINT PK_AssetCategories
		PRIMARY KEY (AssetCategoryId),

	CONSTRAINT UQ_AssetCategories_Name
		UNIQUE (Name)
);