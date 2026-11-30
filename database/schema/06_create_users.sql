USE ITSM;
GO

CREATE TABLE dbo.Users (
	UserId INT IDENTITY(1,1) NOT NULL,
	FirstName NVARCHAR(30) NOT NULL,
	LastName NVARCHAR(30) NOT NULL,
	Email NVARCHAR(255) NOT NULL,
	RoleId INT NOT NULL,
	DepartmentId INT NULL,

	CONSTRAINT PK_Users
		PRIMARY KEY (UserId),

	CONSTRAINT UQ_Users_Email
		UNIQUE (Email),

	CONSTRAINT FK_Users_Roles
		FOREIGN KEY (RoleId)
		REFERENCES dbo.Roles (RoleId),

	CONSTRAINT FK_Users_Departments
		FOREIGN KEY (DepartmentId)
		REFERENCES dbo.Departments (DepartmentId)
);