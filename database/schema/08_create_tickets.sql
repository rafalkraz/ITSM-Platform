USE ITSM;
GO

CREATE SEQUENCE dbo.TicketNumberSequence
	AS INT
	START WITH 100000
	INCREMENT BY 1
	NO CYCLE;

CREATE TABLE dbo.Tickets (
	TicketId INT IDENTITY(1,1) NOT NULL,
	TicketNumber INT NOT NULL
		CONSTRAINT DF_Tickets_TicketNumber
			DEFAULT (NEXT VALUE FOR dbo.TicketNumberSequence),
	Title NVARCHAR(200) NOT NULL,
	Description NVARCHAR(500) NOT NULL,
	Priority TINYINT NOT NULL,
	CreatedAt DATETIME2 NOT NULL
		CONSTRAINT DF_Tickets_CreatedAt DEFAULT SYSUTCDATETIME(),
	ResolvedAt DATETIME2 NULL,
	CreatedById INT NOT NULL,
	AssignedToId INT NULL,
	TicketCategoryId INT NULL,
	AssetId INT NULL,
	StatusId INT NOT NULL,

	CONSTRAINT PK_Tickets
		PRIMARY KEY (TicketId),

	CONSTRAINT FK_Tickets_Users_CreatedById
		FOREIGN KEY (CreatedById)
		REFERENCES dbo.Users (UserId),

	CONSTRAINT FK_Tickets_Users_AssignedToId
		FOREIGN KEY (AssignedToId)
		REFERENCES dbo.Users (UserId)
		ON DELETE SET NULL,

	CONSTRAINT FK_Tickets_TicketCategories
		FOREIGN KEY (TicketCategoryId)
		REFERENCES dbo.TicketCategories (TicketCategoryId),

	CONSTRAINT FK_Tickets_Assets
		FOREIGN KEY (AssetId)
		REFERENCES dbo.Assets (AssetId),

	CONSTRAINT FK_Tickets_StatusCategories
		FOREIGN KEY (StatusId)
		REFERENCES dbo.StatusCategories (StatusCategoryId),

	CONSTRAINT CK_Tickets_Priority
		CHECK (Priority BETWEEN 1 AND 4),

	CONSTRAINT CK_Tickets_ResolvedAt
		CHECK (ResolvedAt >= CreatedAt),

	CONSTRAINT CK_Tickets_TicketNumber
		CHECK (TicketNumber > 0),

	CONSTRAINT UQ_Tickets_TicketNumber
		UNIQUE (TicketNumber)
);