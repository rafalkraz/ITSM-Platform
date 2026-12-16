USE ITSM;
GO

DECLARE @Now DATETIME2 = SYSUTCDATETIME(); 

INSERT INTO dbo.Tickets (TicketNumber, Title, Description, Priority, CreatedAt, ResolvedAt, CreatedById, AssignedToId, TicketCategoryId, AssetId, StatusId)
SELECT
    Source.TicketNumber,
    Source.Title,
    Source.Description,
    Source.Priority,
    Source.CreatedAt,
    Source.ResolvedAt,
    CU.UserId,
    AU.UserId,
    TC.TicketCategoryId,
    A.AssetId,
    SC.StatusCategoryId
FROM (
	VALUES
    (
        1,
        N'Laptop does not start',
        N'Laptop does not respond after pressing the power button.',
        2,
        DATEADD(DAY, -2, @Now),
        NULL,
        N'katarzyna.mazur@example.com',
        NULL,
        N'Hardware',
        N'AST-004',
        N'Open'
    ),
    (
        2,
        N'Outlook cannot connect',
        N'Outlook cannot connect to the mail server and does not receive new messages.',
        2,
        DATEADD(DAY, -3, @Now),
        NULL,
        N'tomasz.krawczyk@example.com',
        N'piotr.kowalski@example.com',
        N'Email',
        NULL,
        N'In Progress'
    ),
    (
        3,
        N'Password reset request',
        N'User has forgotten the password and requests a password reset.',
        3,
        DATEADD(DAY, -5, @Now),
        DATEADD(DAY, -4, @Now),
        N'marta.zielinska@example.com',
        N'anna.wisniewska@example.com',
        N'Access Management',
        NULL,
        N'Resolved'
    ),
    (
        4,
        N'VPN connection failure',
        N'User cannot establish a VPN connection to the corporate network.',
        2,
        DATEADD(DAY, -2, @Now),
        NULL,
        N'pawel.szymanski@example.com',
        N'michal.wojcik@example.com',
        N'Network',
        NULL,
        N'In Progress'
    ),
    (
        5,
        N'Printer offline',
        N'Office printer appears offline despite being connected to the network.',
        3,
        DATEADD(DAY, -4, @Now),
        NULL,
        N'julia.wozniak@example.com',
        N'piotr.kowalski@example.com',
        N'Printing',
        N'AST-010',
        N'Pending'
    ),
    (
        6,
        N'Microsoft Teams crashes',
        N'Microsoft Teams closes unexpectedly during video meetings.',
        3,
        DATEADD(DAY, -1, @Now),
        NULL,
        N'robert.dabrowski@example.com',
        NULL,
        N'Software',
        NULL,
        N'Open'
    ),
    (
        7,
        N'Suspicious email received',
        N'User received a suspicious email containing a potentially malicious attachment.',
        1,
        DATEADD(HOUR, -2, @Now),
        NULL,
        N'monika.krol@example.com',
        N'adam.nowak@example.com',
        N'Security',
        NULL,
        N'In Progress'
    ),
    (
        8,
        N'External monitor not detected',
        N'External monitor is not detected when connected to the docking station.',
        3,
        DATEADD(DAY, -7, @Now),
        DATEADD(DAY, -6, @Now),
        N'adam.nowak@example.com',
        N'piotr.kowalski@example.com',
        N'Hardware',
        N'AST-008',
        N'Resolved'
    ),
    (
        9,
        N'New employee account request',
        N'New employee requires a domain account and Microsoft 365 access.',
        3,
        DATEADD(DAY, -14, @Now),
        DATEADD(DAY, -12, @Now),
        N'katarzyna.mazur@example.com',
        N'anna.wisniewska@example.com',
        N'Access Management',
        NULL,
        N'Closed'
    ),
    (
        10,
        N'Slow internet connection',
        N'User experiences slow internet speeds and intermittent connectivity issues.',
        3,
        DATEADD(DAY, -3, @Now),
        NULL,
        N'jakub.lewandowski@example.com',
        N'michal.wojcik@example.com',
        NULL,
        NULL,
        N'Pending'
    ),
    (
        11,
        N'Software installation request',
        N'User requests installation of additional software required for daily work.',
        4,
        DATEADD(HOUR, -5, @Now),
        NULL,
        N'tomasz.krawczyk@example.com',
        NULL,
        N'Software',
        NULL,
        N'Open'
    ),
    (
        12,
        N'Laptop battery issue',
        N'Laptop battery discharges rapidly and does not hold a charge.',
        3,
        DATEADD(DAY, -18, @Now),
        DATEADD(DAY, -14, @Now),
        N'anna.wisniewska@example.com',
        N'piotr.kowalski@example.com',
        N'Hardware',
        N'AST-003',
        N'Closed'
    ),
    (
        13,
        N'Shared mailbox access request',
        N'User requires access to a shared departmental mailbox.',
        3,
        DATEADD(DAY, -6, @Now),
        DATEADD(DAY, -5, @Now),
        N'marta.zielinska@example.com',
        N'anna.wisniewska@example.com',
        N'Email',
        NULL,
        N'Resolved'
    ),
    (
        14,
        N'Network switch failure',
        N'Network switch stopped responding, causing connectivity loss for multiple users.',
        1,
        DATEADD(HOUR, -192, @Now),
        DATEADD(HOUR, -190, @Now),
        N'adam.nowak@example.com',
        N'michal.wojcik@example.com',
        N'Network',
        N'AST-014',
        N'Resolved'
    ),
    (
        15,
        N'Missing desktop shortcut',
        N'Application shortcut disappeared from the desktop after a system update.',
        4,
        DATEADD(DAY, -12, @Now),
        DATEADD(DAY, -11, @Now),
        N'pawel.szymanski@example.com',
        N'piotr.kowalski@example.com',
        N'Software',
        NULL,
        N'Closed'
    ),
    (
        16,
        N'Account locked',
        N'User account was locked after multiple unsuccessful login attempts.',
        2,
        DATEADD(HOUR, -96, @Now),
        DATEADD(HOUR, -95, @Now),
        N'robert.dabrowski@example.com',
        N'anna.wisniewska@example.com',
        N'Access Management',
        NULL,
        N'Resolved'
    ),
    (
        17,
        N'Printer paper jam',
        N'Printer repeatedly reports a paper jam during document printing.',
        3,
        DATEADD(DAY, -10, @Now),
        DATEADD(DAY, -9, @Now),
        N'julia.wozniak@example.com',
        N'piotr.kowalski@example.com',
        N'Printing',
        N'AST-011',
        N'Closed'
    ),
    (
        18,
        N'Mobile device configuration',
        N'User requests configuration of a mobile device for corporate email and applications.',
        4,
        DATEADD(DAY, -5, @Now),
        NULL,
        N'monika.krol@example.com',
        N'anna.wisniewska@example.com',
        N'Hardware',
        N'AST-012',
        N'Pending'
    ),
    (
        19,
        N'Antivirus warning',
        N'Endpoint protection software detected a potentially unwanted application.',
        2,
        DATEADD(HOUR, -8, @Now),
        NULL,
        N'piotr.kowalski@example.com',
        N'adam.nowak@example.com',
        N'Security',
        N'AST-002',
        N'In Progress'
    ),
    (
        20,
        N'Duplicate support request',
        N'Ticket was identified as a duplicate of an existing support request.',
        4,
        DATEADD(DAY, -9, @Now),
        NULL,
        N'jakub.lewandowski@example.com',
        NULL,
        N'Other',
        NULL,
        N'Cancelled'
    )
) AS Source (
    TicketNumber,
    Title,
    Description,
    Priority,
    CreatedAt,
    ResolvedAt,
    CreatedByEmail,
    AssignedToEmail,
    TicketCategoryName,
    AssetTag,
    StatusName
)
INNER JOIN dbo.Users AS CU
    ON CU.Email = Source.CreatedByEmail
LEFT JOIN dbo.Users AS AU
    ON AU.Email = Source.AssignedToEmail
LEFT JOIN dbo.TicketCategories AS TC
    ON TC.Name = Source.TicketCategoryName
LEFT JOIN dbo.Assets AS A
    ON A.AssetTag = Source.AssetTag
INNER JOIN dbo.StatusCategories AS SC
    ON SC.Name = Source.StatusName
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Tickets AS Target
    WHERE Target.TicketNumber = Source.TicketNumber
);