
UPDATE users
SET password = CASE email
                   WHEN 'admin@local.dev' THEN '<$2a$10$DZV6tFxIlA6Wp6Ff.dJH/eYVOlB3sC2PLNI5uIS/ldGBorIfdE/xy>'
                   WHEN 'recruiter@local.dev' THEN '<$2a$10$Gupl9pFlX28YUpIdoi2XGupl4yHOOEiLXC8PbWu9ayR0IpgqQiR12>'
                   WHEN 'candidate@local.dev' THEN '<$2a$10$IDeRdwP0lvONVUQOX47NHO67LXNULOKUnBzHNIvorBdir1YN1cmnC>'
    END
WHERE email IN (
                'admin@local.dev',
                'recruiter@local.dev',
                'candidate@local.dev'
    );
