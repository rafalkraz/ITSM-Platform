USE ITSM;
GO

CREATE TABLE dbo.StatusCategories (
	StatusCategoryId INT IDENTITY(1,1) NOT NULL,
	Name NVARCHAR(50) NOT NULL,

	CONSTRAINT PK_StatusCategories
		PRIMARY KEY (StatusCategoryId),

	CONSTRAINT UQ_StatusCategories_Name
		UNIQUE (Name)
);