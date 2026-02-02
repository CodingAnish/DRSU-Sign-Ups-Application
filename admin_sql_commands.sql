-- ============================================================================
-- SQL Commands for Managing Admin Access
-- DRSU Sign-Ups Application
-- ============================================================================

-- -----------------------------------------------------------------------------
-- 1. VIEW ALL USERS AND THEIR ADMIN STATUS
-- -----------------------------------------------------------------------------
SELECT 
    email, 
    first_name, 
    last_name, 
    grade,
    is_admin,
    CASE WHEN is_admin = true THEN 'Admin' ELSE 'Regular User' END as status
FROM "user"
ORDER BY last_name, first_name;


-- -----------------------------------------------------------------------------
-- 2. VIEW ONLY CURRENT ADMINS
-- -----------------------------------------------------------------------------
SELECT email, first_name, last_name, grade
FROM "user"
WHERE is_admin = true
ORDER BY last_name, first_name;


-- -----------------------------------------------------------------------------
-- 3. VIEW ONLY NON-ADMINS
-- -----------------------------------------------------------------------------
SELECT email, first_name, last_name, grade
FROM "user"
WHERE is_admin = false
ORDER BY last_name, first_name;


-- -----------------------------------------------------------------------------
-- 4. GRANT ADMIN ACCESS (Can be reversed with command #5)
-- -----------------------------------------------------------------------------
-- Replace 'user@example.com' with the actual email address

UPDATE "user" 
SET is_admin = true 
WHERE email = 'user@example.com';

-- Verify the change:
SELECT email, first_name, last_name, is_admin 
FROM "user" 
WHERE email = 'user@example.com';


-- -----------------------------------------------------------------------------
-- 5. REVOKE ADMIN ACCESS (Can be reversed with command #4)
-- -----------------------------------------------------------------------------
-- Replace 'user@example.com' with the actual email address

UPDATE "user" 
SET is_admin = false 
WHERE email = 'user@example.com';

-- Verify the change:
SELECT email, first_name, last_name, is_admin 
FROM "user" 
WHERE email = 'user@example.com';


-- -----------------------------------------------------------------------------
-- 6. GRANT ADMIN ACCESS TO MULTIPLE USERS AT ONCE
-- -----------------------------------------------------------------------------
-- Replace with actual email addresses

UPDATE "user" 
SET is_admin = true 
WHERE email IN ('user1@example.com', 'user2@example.com', 'user3@example.com');


-- -----------------------------------------------------------------------------
-- 7. REVOKE ADMIN ACCESS FROM MULTIPLE USERS AT ONCE
-- -----------------------------------------------------------------------------
-- Replace with actual email addresses

UPDATE "user" 
SET is_admin = false 
WHERE email IN ('user1@example.com', 'user2@example.com', 'user3@example.com');


-- -----------------------------------------------------------------------------
-- 8. COUNT HOW MANY ADMINS EXIST
-- -----------------------------------------------------------------------------
SELECT 
    COUNT(*) as total_admins,
    (SELECT COUNT(*) FROM "user") as total_users,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM "user"), 2) as admin_percentage
FROM "user"
WHERE is_admin = true;


-- -----------------------------------------------------------------------------
-- 9. BACKUP: VIEW CURRENT STATE BEFORE MAKING CHANGES
-- -----------------------------------------------------------------------------
-- Run this BEFORE making changes so you know what to revert to

SELECT 
    email,
    first_name || ' ' || last_name as full_name,
    is_admin,
    'UPDATE "user" SET is_admin = ' || is_admin || ' WHERE email = ''' || email || ''';' as restore_command
FROM "user"
ORDER BY email;


-- -----------------------------------------------------------------------------
-- 10. MAKE YOUR FIRST ADMIN
-- -----------------------------------------------------------------------------
-- Replace with YOUR email address to give yourself admin access

UPDATE "user" 
SET is_admin = true 
WHERE email = 'your-email@example.com';

-- Confirm you're now an admin:
SELECT email, first_name, last_name, is_admin 
FROM "user" 
WHERE email = 'your-email@example.com';


-- ============================================================================
-- QUICK REFERENCE
-- ============================================================================
-- Grant admin:  UPDATE "user" SET is_admin = true WHERE email = 'email@example.com';
-- Revoke admin: UPDATE "user" SET is_admin = false WHERE email = 'email@example.com';
-- Check status: SELECT email, is_admin FROM "user" WHERE email = 'email@example.com';
-- ============================================================================
