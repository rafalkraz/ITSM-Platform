USE ITSM;
GO

CREATE TABLE dbo.TicketHistory (
	TicketHistoryId INT IDENTITY(1,1) NOT NULL,
	ChangedAt DATETIME2 NOT NULL
		CONSTRAINT DF_TicketHistory_ChangedAt DEFAULT SYSUTCDATETIME(),
	OldStatusId INT NULL,
	NewStatusId INT NOT NULL,
	TicketId INT NOT NULL,
	AuthorId INT NOT NULL,

	CONSTRAINT PK_TicketHistory
		PRIMARY KEY (TicketHistoryId),

	CONSTRAINT FK_TicketHistory_StatusCategories_OldStatusId
		FOREIGN KEY (OldStatusId)
		REFERENCES dbo.StatusCategories (StatusCategoryId),

	CONSTRAINT FK_TicketHistory_StatusCategories_NewStatusId
		FOREIGN KEY (NewStatusId)
		REFERENCES dbo.StatusCategories (StatusCategoryId),

	CONSTRAINT FK_TicketHistory_Tickets
		FOREIGN KEY (TicketId)
		REFERENCES dbo.Tickets (TicketId)
		ON DELETE CASCADE,

	CONSTRAINT FK_TicketHistory_Users
		FOREIGN KEY (AuthorId)
		REFERENCES dbo.Users (UserId),

	CONSTRAINT CK_TicketHistory_StatusChange
		CHECK (NewStatusId <> OldStatusId)
);