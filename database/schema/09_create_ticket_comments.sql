USE ITSM;
GO

CREATE TABLE dbo.TicketComments (
	TicketCommentId INT IDENTITY(1,1) NOT NULL,
	Comment NVARCHAR(1000) NOT NULL,
	CreatedAt DATETIME2 NOT NULL
		CONSTRAINT DF_TicketComments_CreatedAt DEFAULT SYSUTCDATETIME(),
	Type BIT NOT NULL
		CONSTRAINT DF_TicketComments_Type DEFAULT 0,
	AuthorId INT NOT NULL,
	TicketId INT NOT NULL,

	CONSTRAINT PK_TicketComments
		PRIMARY KEY (TicketCommentId),

	CONSTRAINT FK_TicketComments_Users
		FOREIGN KEY (AuthorId)
		REFERENCES dbo.Users (UserId),

	CONSTRAINT FK_TicketComments_Tickets
		FOREIGN KEY (TicketId)
		REFERENCES dbo.Tickets (TicketId)
		ON DELETE CASCADE
);