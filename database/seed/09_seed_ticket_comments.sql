USE ITSM;
GO

INSERT INTO dbo.TicketComments (TicketId, AuthorId, Comment, Type, CreatedAt)
SELECT 
	T.TicketId,
	U.UserId,
	Source.Comment,
	Source.Type,
	DATEADD(MINUTE, CreatedAtDiff, T.CreatedAt)
FROM (
	VALUES 
	(1, N'katarzyna.mazur@example.com', N'The laptop is connected to the power adapter, but the power indicator remains off.', 0, 15),
	(2, N'piotr.kowalski@example.com', N'Please restart Outlook and check whether the issue persists.', 0, 30),
	(2, N'piotr.kowalski@example.com', N'Investigating the Outlook profile and Exchange connectivity.', 1, 45),
	(2, N'tomasz.krawczyk@example.com', N'Restarting Outlook did not resolve the issue.', 0, 60),
	(3, N'anna.wisniewska@example.com', N'Your identity has been verified. We will proceed with the password reset.', 0, 15),
	(4, N'michal.wojcik@example.com', N'VPN client logs indicate an authentication failure.', 1, 30),
	(4, N'pawel.szymanski@example.com', N'The problem also occurs when using a different network.', 0, 90),
	(5, N'piotr.kowalski@example.com', N'Please confirm whether other employees can access the printer.', 0, 60),
	(7, N'adam.nowak@example.com', N'The suspicious attachment requires further security analysis.', 1, 10),
	(7, N'adam.nowak@example.com', N'Please do not open the attachment or forward the message to other users.', 0, 20),
	(8, N'piotr.kowalski@example.com', N'Please disconnect the docking station and reconnect the monitor.', 0, 60),
	(9, N'anna.wisniewska@example.com', N'Active Directory account created. Microsoft 365 license assignment is pending.', 1, 120),
	(14, N'michal.wojcik@example.com', N'The network switch is unresponsive. Further diagnostics are in progress.', 1, 15),
	(14, N'michal.wojcik@example.com', N'Network connectivity has been restored.', 0, 120),
	(16, N'anna.wisniewska@example.com', N'Your account has been unlocked successfully.', 0, 60)
) AS Source (TicketNumber, AuthorEmail, Comment, Type, CreatedAtDiff)
INNER JOIN dbo.Users AS U
	ON U.Email = Source.AuthorEmail
INNER JOIN dbo.Tickets AS T
	ON T.TicketNumber = Source.TicketNumber
WHERE NOT EXISTS (
	SELECT 1
	FROM dbo.TicketComments AS Target
	WHERE T.TicketId = Target.TicketId 
		AND U.UserId = Target.AuthorId 
		AND Source.Comment = Target.Comment 
		AND Source.Type = Target.Type 
		AND Target.CreatedAt = DATEADD(MINUTE, Source.CreatedAtDiff, T.CreatedAt)
);