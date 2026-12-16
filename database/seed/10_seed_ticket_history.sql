USE ITSM;
GO

INSERT INTO dbo.TicketHistory (ChangedAt, OldStatusId, NewStatusId, TicketId, AuthorId)
SELECT
	T.CreatedAt,
	NULL,
	SC.StatusCategoryId,
	T.TicketId,
	T.CreatedById
FROM dbo.Tickets AS T
INNER JOIN dbo.StatusCategories AS SC
	ON SC.Name = N'Open'
WHERE T.TicketNumber BETWEEN 1 AND 20
	AND NOT EXISTS (
		SELECT 1
		FROM dbo.TicketHistory AS Target
		WHERE T.CreatedAt = Target.ChangedAt
			AND Target.OldStatusId IS NULL
			AND SC.StatusCategoryId = Target.NewStatusId
			AND T.TicketId = Target.TicketId
			AND T.CreatedById = Target.AuthorId
);
GO

INSERT INTO dbo.TicketHistory (ChangedAt, OldStatusId, NewStatusId, TicketId, AuthorId)
SELECT 
	DATEADD(MINUTE, Source.ChangedAtDiff, T.CreatedAt),
	OS.StatusCategoryId,
	NS.StatusCategoryId,
	T.TicketId,
	U.UserId
FROM (
	VALUES
		-- Ticket 2
		(2, N'Open', N'In Progress', N'piotr.kowalski@example.com', 10),

		-- Ticket 3
		(3, N'Open', N'In Progress', N'anna.wisniewska@example.com', 5),
		(3, N'In Progress', N'Resolved', N'anna.wisniewska@example.com', 1440),

		-- Ticket 4
		(4, N'Open', N'In Progress', N'michal.wojcik@example.com', 10),

		-- Ticket 5
		(5, N'Open', N'In Progress', N'piotr.kowalski@example.com', 10),
		(5, N'In Progress', N'Pending', N'piotr.kowalski@example.com', 90),

		-- Ticket 7
		(7, N'Open', N'In Progress', N'adam.nowak@example.com', 5),

		-- Ticket 8
		(8, N'Open', N'In Progress', N'piotr.kowalski@example.com', 30),
		(8, N'In Progress', N'Resolved', N'piotr.kowalski@example.com', 1440),

		-- Ticket 9
		(9, N'Open', N'In Progress', N'anna.wisniewska@example.com', 30),
		(9, N'In Progress', N'Resolved', N'anna.wisniewska@example.com', 2880),
		(9, N'Resolved', N'Closed', N'anna.wisniewska@example.com', 3000),

		-- Ticket 10
		(10, N'Open', N'In Progress', N'michal.wojcik@example.com', 15),
		(10, N'In Progress', N'Pending', N'michal.wojcik@example.com', 60),

		-- Ticket 12
		(12, N'Open', N'In Progress', N'piotr.kowalski@example.com', 30),
		(12, N'In Progress', N'Resolved', N'piotr.kowalski@example.com', 5760),
		(12, N'Resolved', N'Closed', N'piotr.kowalski@example.com', 6000),

		-- Ticket 13
		(13, N'Open', N'In Progress', N'anna.wisniewska@example.com', 30),
		(13, N'In Progress', N'Resolved', N'anna.wisniewska@example.com', 1440),

		-- Ticket 14
		(14, N'Open', N'In Progress', N'michal.wojcik@example.com', 5),
		(14, N'In Progress', N'Resolved', N'michal.wojcik@example.com', 120),

		-- Ticket 15
		(15, N'Open', N'In Progress', N'piotr.kowalski@example.com', 10),
		(15, N'In Progress', N'Resolved', N'piotr.kowalski@example.com', 1440),
		(15, N'Resolved', N'Closed', N'piotr.kowalski@example.com', 1500),

		-- Ticket 16
		(16, N'Open', N'In Progress', N'anna.wisniewska@example.com', 5),
		(16, N'In Progress', N'Resolved', N'anna.wisniewska@example.com', 60),

		-- Ticket 17
		(17, N'Open', N'In Progress', N'piotr.kowalski@example.com', 10),
		(17, N'In Progress', N'Resolved', N'piotr.kowalski@example.com', 1440),
		(17, N'Resolved', N'Closed', N'piotr.kowalski@example.com', 1500),

		-- Ticket 18
		(18, N'Open', N'In Progress', N'anna.wisniewska@example.com', 30),
		(18, N'In Progress', N'Pending', N'anna.wisniewska@example.com', 90),

		-- Ticket 19
		(19, N'Open', N'In Progress', N'adam.nowak@example.com', 5),

		-- Ticket 20
		(20, N'Open', N'Cancelled', N'adam.nowak@example.com', 30)
) AS Source (TicketNumber, OldStatusName, NewStatusName, AuthorEmail, ChangedAtDiff)
INNER JOIN dbo.Tickets AS T
	ON T.TicketNumber = Source.TicketNumber
INNER JOIN dbo.Users AS U
	ON U.Email = Source.AuthorEmail
INNER JOIN dbo.StatusCategories AS OS
	ON OS.Name = Source.OldStatusName
INNER JOIN dbo.StatusCategories AS NS
	ON NS.Name = Source.NewStatusName
WHERE NOT EXISTS (
	SELECT 1
	FROM dbo.TicketHistory AS Target
	WHERE T.TicketId = Target.TicketId
		AND OS.StatusCategoryId = Target.OldStatusId
		AND NS.StatusCategoryId = Target.NewStatusId
		AND U.UserId = Target.AuthorId
		AND DATEADD(MINUTE, Source.ChangedAtDiff, T.CreatedAt) = Target.ChangedAt
);