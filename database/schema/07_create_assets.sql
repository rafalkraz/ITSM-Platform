USE ITSM;
GO

CREATE TABLE dbo.Assets (
	AssetId INT IDENTITY(1,1) NOT NULL,
	AssetName NVARCHAR(50) NOT NULL,
	SerialNumber NVARCHAR(100) NULL,
	AssetTag NVARCHAR(50) NOT NULL,
	AssetCategoryId INT NOT NULL,
	AssignedUserId INT NULL,

	CONSTRAINT PK_Assets
		PRIMARY KEY (AssetId),

	CONSTRAINT UQ_Assets_AssetTag
		UNIQUE (AssetTag),

	CONSTRAINT FK_Assets_AssetCategories
		FOREIGN KEY (AssetCategoryId)
		REFERENCES dbo.AssetCategories (AssetCategoryId),

	CONSTRAINT FK_Assets_Users
		FOREIGN KEY (AssignedUserId)
		REFERENCES dbo.Users (UserId)
		ON DELETE SET NULL
);