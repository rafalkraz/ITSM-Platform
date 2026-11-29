USE ITSM;
GO

CREATE TABLE dbo.Departments (
	DepartmentId INT IDENTITY(1,1) NOT NULL,
	Name NVARCHAR(50) NOT NULL,
	Description NVARCHAR(500) NULL,

	CONSTRAINT PK_Departments
		PRIMARY KEY (DepartmentId),

	CONSTRAINT UQ_Departments_Name
		UNIQUE (Name)
);