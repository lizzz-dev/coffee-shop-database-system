SHOW USER;

SELECT sys_context('USERENV','CON_NAME') FROM dual;


/* =========================================================
   SYSTEM LEVEL SCRIPT
   Coffee Shop Management System
   Used for DBA / Admin tasks
   ========================================================= */


/* ================================
   1. CREATE TABLESPACES
   ================================ */

-- Permanent tablespace for Coffee Shop data
CREATE TABLESPACE coffee_ts
DATAFILE 'coffee_ts.dbf'
SIZE 100M
AUTOEXTEND ON NEXT 20M MAXSIZE 500M;

-- Temporary tablespace for temporary operations
CREATE TEMPORARY TABLESPACE coffee_temp
TEMPFILE 'coffee_temp.dbf'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 200M;


/* ================================
   2. CREATE USERS (4 USERS)
   ================================ */

CREATE USER admin_user
IDENTIFIED BY admin123
DEFAULT TABLESPACE coffee_ts
TEMPORARY TABLESPACE coffee_temp;

CREATE USER manager_user
IDENTIFIED BY manager123
DEFAULT TABLESPACE coffee_ts
TEMPORARY TABLESPACE coffee_temp;

CREATE USER cashier_user
IDENTIFIED BY cashier123
DEFAULT TABLESPACE coffee_ts
TEMPORARY TABLESPACE coffee_temp;

CREATE USER inventory_user
IDENTIFIED BY inventory123
DEFAULT TABLESPACE coffee_ts
TEMPORARY TABLESPACE coffee_temp;


/* ================================
   3. ASSIGN QUOTAS (ALTER USER)
   ================================ */

ALTER USER admin_user QUOTA UNLIMITED ON coffee_ts;
ALTER USER manager_user QUOTA 100M ON coffee_ts;
ALTER USER cashier_user QUOTA 50M ON coffee_ts;
ALTER USER inventory_user QUOTA 50M ON coffee_ts;


/* ================================
   4. ALTER USER (OPTIONAL ADD-ON)
   ================================ */

-- Example of ALTER USER to change password

-- ALTER USER cashier_user IDENTIFIED BY cashier456;


/* ================================
   5. CREATE ROLES
   ================================ */

CREATE ROLE admin_role;
CREATE ROLE manager_role;
CREATE ROLE cashier_role;
CREATE ROLE inventory_role;


/* ================================
   6. GRANT SYSTEM PRIVILEGES TO ROLES
   ================================ */

GRANT CREATE SESSION, CREATE TABLE TO admin_role;
GRANT CREATE SESSION TO manager_role;
GRANT CREATE SESSION TO cashier_role;
GRANT CREATE SESSION TO inventory_role;

GRANT CREATE TRIGGER TO admin_role;

GRANT CREATE SEQUENCE TO admin_role;

GRANT CREATE PROCEDURE TO admin_role;

/* ================================
   7. ASSIGN ROLES TO USERS
   ================================ */

GRANT admin_role TO admin_user;
GRANT manager_role TO manager_user;
GRANT cashier_role TO cashier_user;
GRANT inventory_role TO inventory_user;


/* ================================
   8. DATABASE EXPANSION METHOD
   ================================ */

-- Increasing size of datafile as database grows
ALTER DATABASE DATAFILE 'coffee_ts.dbf'
RESIZE 200M;


/* ================================
   9. DROP USER (OPTIONAL – COMMENTED)
   ================================ */

-- Example of DROP USER command
-- Commented to avoid accidental deletion

-- DROP USER inventory_user CASCADE;


/* ================================
   END OF SYSTEM SCRIPT
   ================================ */

