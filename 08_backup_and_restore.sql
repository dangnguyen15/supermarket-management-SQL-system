-- Backup database
BACKUP DATABASE v1SupermarketManagement
TO DISK = 'D:\Backup\Full\v1SupermarketManagement_FULL.bak'
WITH FORMAT, INIT, NAME = 'Full Backup';

-- Restore database
RESTORE DATABASE v1SupermarketManagement
FROM DISK = 'D:\Backup\Full\v1SupermarketManagement_FULL.bak'
WITH MOVE 'v1SupermarketManagement' TO 'D:\SQL_DATA\v1SupermarketManagement.mdf',
     MOVE 'v1SupermarketManagement_log' TO 'D:\SQL_DATA\v1SupermarketManagement_log.ldf',
     REPLACE;