DECLARE
    @ChangeNumber NVARCHAR(50) = '<CHANGE_NUMBER>', --Ex:CHG19072026
    @Drive NVARCHAR(10) = '<Drive Location>', --Ex:H:\
    @BasePath NVARCHAR(500),
    @InstanceName NVARCHAR(200),
    @FinalPath NVARCHAR(500),
    @DateStr NVARCHAR(20),
    @SQL NVARCHAR(MAX),
    @DBName SYSNAME,
    @BackupFile NVARCHAR(1000)

/*  Step 1: Get Date in required format */
SET @DateStr = CONVERT(VARCHAR(8), GETDATE(), 112)  -- YYYYMMDD

/* Convert to DDMMYYYY */
SET @DateStr = SUBSTRING(@DateStr,7,2) + SUBSTRING(@DateStr,5,2) + SUBSTRING(@DateStr,1,4)

/*  Step 2: Get Instance Name */
SET @InstanceName = REPLACE(@@SERVERNAME, '\', '_')

/*  Step 3: Build Paths */
SET @BasePath = @Drive + @ChangeNumber + '_BKP_' + @DateStr
SET @FinalPath = @BasePath + '\' + @InstanceName

/*  Step 4: Create directories */
EXEC master.dbo.xp_create_subdir @BasePath
EXEC master.dbo.xp_create_subdir @FinalPath

PRINT 'Backup Path: ' + @FinalPath

/*  Step 5: Cursor for all databases */
DECLARE db_cursor CURSOR FOR
SELECT name 
FROM sys.databases
WHERE state_desc = 'ONLINE'
AND name NOT IN ('tempdb')
AND source_database_id IS NULL


OPEN db_cursor
FETCH NEXT FROM db_cursor INTO @DBName

WHILE @@FETCH_STATUS = 0
BEGIN
    /*  Build backup file name */
    SET @BackupFile = @FinalPath + '\' 
        + @DBName + '_BKP_' 
        + REPLACE(CONVERT(VARCHAR(20), GETDATE(), 120), ':', '') + '.bak'

    /*  Backup command */
    SET @SQL = '
    BACKUP DATABASE [' + @DBName + '] 
    TO DISK = ''' + @BackupFile + '''
    WITH INIT, COMPRESSION, STATS = 10'

    PRINT @SQL
    EXEC (@SQL)

    /*  Verify backup Intergrity */
    SET @SQL = '
    RESTORE VERIFYONLY 
    FROM DISK = ''' + @BackupFile + ''''

    EXEC (@SQL)

    FETCH NEXT FROM db_cursor INTO @DBName
END
 
CLOSE db_cursor
DEALLOCATE db_cursor
