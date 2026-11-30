USE ITSM;
GO

CREATE UNIQUE INDEX UX_Assets_SerialNumber
ON dbo.Assets (SerialNumber)
WHERE SerialNumber IS NOT NULL;