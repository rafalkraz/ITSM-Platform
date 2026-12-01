USE ITSM;
GO

INSERT INTO dbo.Users (FirstName, LastName, Email, RoleId, DepartmentId)
SELECT
	Source.FirstName,
	Source.LastName,
	Source.Email,
	R.RoleId,
	D.DepartmentId
FROM (
	VALUES
		(N'Adam', N'Nowak', N'adam.nowak@example.com', N'Administrator', N'IT'),
		(N'Piotr', N'Kowalski', N'piotr.kowalski@example.com', N'Technician', N'IT'),
		(N'Anna', N'Wiśniewska', N'anna.wisniewska@example.com', N'Technician', N'IT'),
		(N'Michał', N'Wójcik', N'michal.wojcik@example.com', N'Technician', N'IT'),
		(N'Katarzyna', N'Mazur', N'katarzyna.mazur@example.com', N'Employee', N'HR'),
		(N'Tomasz', N'Krawczyk', N'tomasz.krawczyk@example.com', N'Employee', N'Finance'),
		(N'Marta', N'Zielińska', N'marta.zielinska@example.com', N'Employee', N'Sales'),
		(N'Paweł', N'Szymański', N'pawel.szymanski@example.com', N'Employee', N'Marketing'),
		(N'Julia', N'Woźniak', N'julia.wozniak@example.com', N'Employee', N'Logistics'),
		(N'Robert', N'Dąbrowski', N'robert.dabrowski@example.com', N'Employee', N'Management'),
		(N'Monika', N'Król', N'monika.krol@example.com', N'Employee', N'Finance'),
		(N'Jakub', N'Lewandowski', N'jakub.lewandowski@example.com', N'Employee', NULL)
) AS Source (FirstName, LastName, Email, RoleName, DepartmentName)
INNER JOIN dbo.Roles AS R
	ON R.Name = Source.RoleName
LEFT JOIN dbo.Departments AS D
	ON D.Name = Source.DepartmentName
WHERE NOT EXISTS (
	SELECT 1
	FROM dbo.Users AS Target
	WHERE Target.Email = Source.Email
);