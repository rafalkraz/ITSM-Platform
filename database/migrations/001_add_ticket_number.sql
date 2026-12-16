USE ITSM;
GO

CREATE SEQUENCE dbo.TicketNumberSequence
	AS INT
	START WITH 100000
	INCREMENT BY 1
	NO CYCLE;
GO

ALTER TABLE dbo.Tickets 
ADD TicketNumber INT NOT NULL
	CONSTRAINT DF_Tickets_TicketNumber
		DEFAULT (NEXT VALUE FOR dbo.TicketNumberSequence);
GO

ALTER TABLE dbo.Tickets
ADD CONSTRAINT CK_Tickets_TicketNumber
	CHECK (TicketNumber > 0),
	CONSTRAINT UQ_Tickets_TicketNumber
	UNIQUE (TicketNumber);
GO