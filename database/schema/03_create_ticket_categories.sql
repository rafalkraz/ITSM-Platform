USE ITSM;
GO

CREATE TABLE dbo.TicketCategories (
	TicketCategoryId INT IDENTITY(1,1) NOT NULL,
	Name NVARCHAR(50) NOT NULL,

	CONSTRAINT PK_TicketCategories
		PRIMARY KEY (TicketCategoryId),

	CONSTRAINT UQ_TicketCategories_Name
		UNIQUE (Name)
);