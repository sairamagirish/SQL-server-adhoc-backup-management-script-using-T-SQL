# SQL-server-adhoc-backup-management-script-using-T-SQL
T-SQL automation solution for SQL Server database ADhoc backups. Features dynamic folder creation, instance-based backup organization, backup compression, and automated backup generation for all online databases.

# workflow :

![this is an image ](https://github.com/sairamagirish/SQL-server-adhoc-backup-management-script-using-T-SQL/blob/main/sairamagirish-sql-server-adhoc-backup-management-script-using-t-sql-diagram.png)
## Overview

This project provides a reusable T-SQL automation script for performing full backups of all databases hosted on a SQL Server instance.

When executed from the **master** database, the script automatically identifies all online databases (excluding tempdb) and performs a compressed full backup of each database without requiring any database names to be specified manually.

The solution is designed to simplify backup operations across multiple SQL Server environments where backup directory structures may differ from server to server. To accommodate this, the script requires only two user-defined parameters before execution:

- **Change Number**: Used for change tracking, auditability, and backup identification.
- **Backup Drive Location**: Specifies the target drive where backups should be stored.

Using these inputs, the script dynamically:

- Creates a standardized backup folder structure.
- Generates date-based backup directories.
- Creates instance-specific backup paths automatically.
- Backs up any number of online databases available on the SQL Server instance.
- Applies backup compression to optimize storage usage.
- Generates uniquely named backup files for each database.

This approach eliminates the need to manually prepare backup folders or write database-specific backup commands, making the solution suitable for both standalone and large-scale SQL Server environments.

## Features

- Dynamic folder creation using xp_create_subdir
- Automatic backup file naming
- Instance-aware backup organization
- Compressed backups
- Multi-database backup support

## Sample Folder Structure

H:\
└── CHG0120822_BKP_19072026
    └── SERVER01_SQL01
        ├── master_BKP_2026-07-19.bak
        ├── model_BKP_2026-07-19.bak
        ├── msdb_BKP_2026-07-19.bak
        └── UserDB_BKP_2026-07-19.bak

## Key Benefits

- Single execution backs up all online databases.
- No need to maintain database-specific backup scripts.
- Works across environments with different backup drive structures.
- Consistent folder and file naming conventions.
- Supports change management and audit requirements through Change Number tagging.
- Reduces manual DBA effort and operational risk.

## Technologies

- Microsoft SQL Server
- T-SQL
- Database Administration
- Backup Automation

## Author

Sai Rama Girish Kuppili
Database Engineer
