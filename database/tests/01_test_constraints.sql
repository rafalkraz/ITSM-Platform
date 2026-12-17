USE ITSM;
GO


-- TC-01: Role name uniqueness
IF @@TRANCOUNT <> 0
BEGIN
	THROW 51000, 'An active transaction already exists.', 1;
END;

BEGIN TRY

	BEGIN TRANSACTION;

	INSERT INTO dbo.Roles (Name)
	VALUES (N'Employee');

	ROLLBACK TRANSACTION;

	THROW 51001, 'TEST FAILED: Duplicate role was accepted.', 1;

END TRY
BEGIN CATCH
	
	IF XACT_STATE() <> 0
	BEGIN
		ROLLBACK TRANSACTION;
	END;

	IF ERROR_NUMBER() = 2627
	BEGIN
		PRINT 'TEST PASSED: Duplicate role was rejected.';
	END
	ELSE
	BEGIN
		THROW;
	END;

END CATCH;

GO

-- TC-02: User email uniqueness

IF @@TRANCOUNT <> 0
BEGIN
	THROW 51000, 'An active transaction already exists.', 1;
END;

BEGIN TRY

	BEGIN TRANSACTION;

	INSERT INTO dbo.Users (FirstName, LastName, Email, RoleId)
	VALUES (
		N'Piotr', 
		N'Kowalski', 
		N'piotr.kowalski@example.com', 
		(SELECT RoleId FROM dbo.Roles WHERE Name = N'Employee')
	);

	ROLLBACK TRANSACTION;

	THROW 51001, 'TEST FAILED: Duplicate email was accepted.', 1;

END TRY
BEGIN CATCH
	
	IF XACT_STATE() <> 0
	BEGIN
		ROLLBACK TRANSACTION;
	END;

	IF ERROR_NUMBER() = 2627
	BEGIN
		PRINT 'TEST PASSED: Duplicate email was rejected.';
	END
	ELSE
	BEGIN
		THROW;
	END;

END CATCH;

GO

-- TC-03: Invalid user role

IF @@TRANCOUNT <> 0
BEGIN
	THROW 51000, 'An active transaction already exists.', 1;
END;

BEGIN TRY

	BEGIN TRANSACTION;

	DECLARE @InvalidRoleId INT = -1;

	IF EXISTS (
		SELECT 1
		FROM dbo.Roles
		WHERE RoleId = @InvalidRoleId
	)
	BEGIN
		THROW 51002, 'Invalid test precondition', 1;
	END;

	INSERT INTO dbo.Users (FirstName, LastName, Email, RoleId)
	VALUES (
		N'Zbigniew', 
		N'Koszalinski', 
		N'zbigniew.koszalinski@example.com', 
		@InvalidRoleId
	);

	ROLLBACK TRANSACTION;

	THROW 51001, 'TEST FAILED: Invalid user role was accepted.', 1;

END TRY
BEGIN CATCH
	
	IF XACT_STATE() <> 0
	BEGIN
		ROLLBACK TRANSACTION;
	END;

	IF ERROR_NUMBER() = 547
	BEGIN
		PRINT 'TEST PASSED: Invalid user role was rejected.';
	END
	ELSE
	BEGIN
		THROW;
	END;

END CATCH;

GO

-- TC-04: User email required

IF @@TRANCOUNT <> 0
BEGIN
	THROW 51000, 'An active transaction already exists.', 1;
END;

BEGIN TRY

	BEGIN TRANSACTION;

	INSERT INTO dbo.Users (FirstName, LastName, Email, RoleId)
	VALUES (
		N'Zbigniew', 
		N'Koszalinski', 
		NULL,
		(SELECT RoleId FROM dbo.Roles WHERE Name = N'Employee')
	);

	ROLLBACK TRANSACTION;

	THROW 51001, 'TEST FAILED: NULL email field was accepted.', 1;

END TRY
BEGIN CATCH
	
	IF XACT_STATE() <> 0
	BEGIN
		ROLLBACK TRANSACTION;
	END;

	IF ERROR_NUMBER() = 515
		AND CHARINDEX(N'Email', ERROR_MESSAGE()) > 0
	BEGIN
		PRINT 'TEST PASSED: NULL email field was rejected.';
	END
	ELSE
	BEGIN
		THROW;
	END;

END CATCH;

GO

-- TC-05: Invalid priority

IF @@TRANCOUNT <> 0
BEGIN
	THROW 51000, 'An active transaction already exists.', 1;
END;

BEGIN TRY

	BEGIN TRANSACTION;

	UPDATE dbo.Tickets
	SET Priority = 5
	WHERE TicketNumber = 10;

	ROLLBACK TRANSACTION;

	THROW 51001, 'TEST FAILED: Invalid priority was accepted.', 1;

END TRY
BEGIN CATCH
	
	IF XACT_STATE() <> 0
	BEGIN
		ROLLBACK TRANSACTION;
	END;

	IF ERROR_NUMBER() = 547
		AND CHARINDEX(N'CK_Tickets_Priority', ERROR_MESSAGE()) > 0
	BEGIN
		PRINT 'TEST PASSED: Invalid priority was rejected.';
	END
	ELSE
	BEGIN
		THROW;
	END;

END CATCH;

GO

-- TC-06: Invalid ticket resolved date

IF @@TRANCOUNT <> 0
BEGIN
	THROW 51000, 'An active transaction already exists.', 1;
END;

BEGIN TRY

	BEGIN TRANSACTION;

	UPDATE dbo.Tickets
	SET ResolvedAt = DATEADD(MINUTE, -15, CreatedAt)
	WHERE TicketNumber = 10;

	ROLLBACK TRANSACTION;

	THROW 51001, 'TEST FAILED: Invalid ResolvedAt was accepted.', 1;

END TRY
BEGIN CATCH
	
	IF XACT_STATE() <> 0
	BEGIN
		ROLLBACK TRANSACTION;
	END;

	IF ERROR_NUMBER() = 547
		AND CHARINDEX(N'CK_Tickets_ResolvedAt', ERROR_MESSAGE()) > 0
	BEGIN
		PRINT 'TEST PASSED: Invalid ResolvedAt was rejected.';
	END
	ELSE
	BEGIN
		THROW;
	END;

END CATCH;

GO

-- TC-07: TicketNumber uniqueness

IF @@TRANCOUNT <> 0
BEGIN
	THROW 51000, 'An active transaction already exists.', 1;
END;

BEGIN TRY

	BEGIN TRANSACTION;

	UPDATE dbo.Tickets
	SET TicketNumber = 1
	WHERE TicketNumber = 10;

	ROLLBACK TRANSACTION;

	THROW 51001, 'TEST FAILED: Duplicate TicketNumber was accepted.', 1;

END TRY
BEGIN CATCH
	
	IF XACT_STATE() <> 0
	BEGIN
		ROLLBACK TRANSACTION;
	END;

	IF ERROR_NUMBER() = 2627
		AND CHARINDEX(N'UQ_Tickets_TicketNumber', ERROR_MESSAGE()) > 0
	BEGIN
		PRINT 'TEST PASSED: Duplicate TicketNumber was rejected.';
	END
	ELSE
	BEGIN
		THROW;
	END;

END CATCH;

GO

-- TC-08: SerialNumber uniqueness

IF @@TRANCOUNT <> 0
BEGIN
	THROW 51000, 'An active transaction already exists.', 1;
END;

BEGIN TRY

	BEGIN TRANSACTION;

	DECLARE @AssetCategoryId INT = (
		SELECT AssetCategoryId
		FROM dbo.AssetCategories
		WHERE Name = N'Laptop'
	);

	DECLARE @SerialNumber NVARCHAR(100);

	SELECT TOP (1)
		@SerialNumber = SerialNumber
	FROM dbo.Assets
	WHERE SerialNumber IS NOT NULL
	ORDER BY AssetId;

	IF @SerialNumber IS NULL
	BEGIN
		THROW 51002, 'TEST ERROR: No asset with a serial number found.', 1;
	END;

	INSERT INTO dbo.Assets (AssetName, SerialNumber, AssetTag, AssetCategoryId)
	VALUES (N'Test', @SerialNumber, 'AST-020', @AssetCategoryId)

	ROLLBACK TRANSACTION;

	THROW 51001, 'TEST FAILED: Duplicate SerialNumber was accepted.', 1;

END TRY
BEGIN CATCH
	
	IF XACT_STATE() <> 0
	BEGIN
		ROLLBACK TRANSACTION;
	END;

	IF ERROR_NUMBER() = 2601
		AND CHARINDEX(N'UX_Assets_SerialNumber', ERROR_MESSAGE()) > 0
	BEGIN
		PRINT 'TEST PASSED: Duplicate SerialNumber was rejected.';
	END
	ELSE
	BEGIN
		THROW;
	END;

END CATCH;

GO

-- TC-09: Multiple NULL SerialNumbers with different AssetTags

IF @@TRANCOUNT <> 0
BEGIN
	THROW 51000, 'An active transaction already exists.', 1;
END;

BEGIN TRY

	BEGIN TRANSACTION;

	DECLARE @AssetCategoryId INT = (
		SELECT AssetCategoryId
		FROM dbo.AssetCategories
		WHERE Name = N'Laptop'
	);

	INSERT INTO dbo.Assets (AssetName, SerialNumber, AssetTag, AssetCategoryId)
	VALUES 
		(N'D1', NULL, 'AST-020', @AssetCategoryId),
		(N'D2', NULL, 'AST-021', @AssetCategoryId),
		(N'D3', NULL, 'AST-022', @AssetCategoryId),
		(N'D4', NULL, 'AST-023', @AssetCategoryId)

	ROLLBACK TRANSACTION;

	PRINT 'TEST PASSED: Multiple NULL SerialNumbers with different AssetTags were accepted.';

END TRY
BEGIN CATCH
	
	IF XACT_STATE() <> 0
	BEGIN
		ROLLBACK TRANSACTION;
	END;

	PRINT 'TEST FAILED: Multiple NULL SerialNumbers with different AssetTags were rejected.';
	THROW;

END CATCH;

GO

-- TC-10: Create valid ticket without TicketNumber and CreatedAt
IF @@TRANCOUNT <> 0
BEGIN
	THROW 51000, 'An active transaction already exists.', 1;
END;

BEGIN TRY

	BEGIN TRANSACTION;

	DECLARE @CreatedById INT = (
		SELECT UserId
		FROM dbo.Users
		WHERE Email = N'anna.wisniewska@example.com'
	);

	DECLARE @StatusId INT = (
		SELECT StatusCategoryId
		FROM dbo.StatusCategories
		WHERE Name = N'Open'
	);

	IF @CreatedById IS NULL OR @StatusId IS NULL
	BEGIN
		THROW 51002, 'TEST ERROR: Required test data not found.', 1;
	END;

	DECLARE @StartedAt DATETIME2 = SYSUTCDATETIME();

	INSERT INTO dbo.Tickets (Title, Description, Priority, CreatedById, StatusId)
	VALUES (N'Test', N'Description test', 4, @CreatedById, @StatusId)

	DECLARE @NewTicketId INT = SCOPE_IDENTITY();
	
	IF NOT EXISTS (
    SELECT 1
    FROM dbo.Tickets
    WHERE TicketId = @NewTicketId
        AND TicketNumber >= 100000
        AND CreatedAt BETWEEN @StartedAt AND SYSUTCDATETIME()
	)
	BEGIN
		THROW 51001, 'TEST FAILED: Invalid default values.', 1;
	END;

	ROLLBACK TRANSACTION;

	PRINT 'TEST PASSED: Creation of valid ticket without TicketNumber and CreatedAt was accepted.';

END TRY
BEGIN CATCH
	
	IF XACT_STATE() <> 0
	BEGIN
		ROLLBACK TRANSACTION;
	END;
	PRINT 'TEST FAILED: Creation of valid ticket without TicketNumber and CreatedAt was rejected.';
	THROW;

END CATCH;

GO