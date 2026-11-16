
-- Set separate passwords for local demo accounts.

UPDATE users
SET password = CASE email
                   WHEN 'admin@local.dev'
                       THEN '<$2a$10$RwBepmzELbAe5TeQZFhUGOUkiWTftiPGW11jqMLTA0PGmZ5J0lg8S>'
                   WHEN 'recruiter@local.dev'
                       THEN '<$2a$10$VqJ1d/F3F.rdPgK/cBLJpecRBJQqY7yJv.zHyqGPaxKtOqLDcDdgy>'
                   WHEN 'candidate@local.dev'
                       THEN '<$2a$10$bXcIifE81cTJiIj5RkeUAefR4XbiQIljZOTsw6sOodfxtoQhDwUkC>'
    END
WHERE email IN (
                'admin@local.dev',
                'recruiter@local.dev',
                'candidate@local.dev'
    );
