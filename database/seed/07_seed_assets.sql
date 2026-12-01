USE ITSM;
GO

INSERT INTO dbo.Assets (AssetName, SerialNumber, AssetTag, AssetCategoryId, AssignedUserId)
SELECT
	Source.AssetName,
    Source.SerialNumber,
    Source.AssetTag,
    A.AssetCategoryId,
    U.UserId
FROM (
	VALUES
        (N'AST-001', N'Dell Latitude 5440', N'DL5440001', N'Laptop', N'adam.nowak@example.com'),
        (N'AST-002', N'Lenovo ThinkPad T14', NULL, N'Laptop', N'piotr.kowalski@example.com'),
        (N'AST-003', N'HP EliteBook 840', N'HP840003', N'Laptop', N'anna.wisniewska@example.com'),
        (N'AST-004', N'Dell Latitude 5540', NULL, N'Laptop', NULL),
        (N'AST-005', N'Lenovo ThinkPad E14', N'LE140005', N'Laptop', NULL),
        (N'AST-006', N'Dell OptiPlex 7010', N'DO7010006', N'Desktop', NULL),
        (N'AST-007', N'HP ProDesk 400', NULL, N'Desktop', NULL),
        (N'AST-008', N'Dell P2422H', N'DP2422008', N'Monitor', N'adam.nowak@example.com'),
        (N'AST-009', N'Lenovo ThinkVision T24i', N'LT240009', N'Monitor', NULL),
        (N'AST-010', N'HP LaserJet Pro M404dn', N'HP404010', N'Printer', NULL),
        (N'AST-011', N'Brother MFC-L2750DW', N'BR275011', N'Printer', NULL),
        (N'AST-012', N'Samsung Galaxy A55', N'SGA55012', N'Smartphone', NULL),
        (N'AST-013', N'Apple iPhone 15', N'IP150013', N'Smartphone', NULL),
        (N'AST-014', N'Cisco Catalyst 9200', N'CC920014', N'Network Device', NULL),
        (N'AST-015', N'Dell PowerEdge R450', N'DPR450015', N'Server', NULL)
) AS Source (AssetTag, AssetName, SerialNumber, AssetCategoryName, AssignedUserEmail)
INNER JOIN dbo.AssetCategories AS A
    ON A.Name = Source.AssetCategoryName
LEFT JOIN dbo.Users AS U
    ON U.Email = Source.AssignedUserEmail
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Assets AS Target
    WHERE Target.AssetTag = Source.AssetTag
);