
-- Table: core.companies

-- DROP TABLE IF EXISTS core.companies;

CREATE TABLE IF NOT EXISTS core.companies
(
    company_id BIGSERIAL,
    company_uuid TEXT NOT NULL DEFAULT uuid_generate_v4(),
    company_code TEXT NOT NULL,

    company_name TEXT NOT NULL,
    legal_name TEXT,
    registration_number TEXT,
    tax_identifier TEXT,

    email TEXT,
    phone TEXT,
    website TEXT,

    address_line1 TEXT,
    city TEXT,
    state_province TEXT,
    country TEXT,

    status TEXT NOT NULL DEFAULT 'ACTIVE',

    posteddatetime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    postedby TEXT,
    updatedby TEXT,
    updateddatetime TIMESTAMP,

    CONSTRAINT pk_companies
        PRIMARY KEY (company_id),

    CONSTRAINT uq_companies_uuid
        UNIQUE (company_uuid),

    CONSTRAINT uq_companies_code
        UNIQUE (company_code),

    CONSTRAINT chk_companies_status
        CHECK (status IN ('ACTIVE', 'INACTIVE', 'SUSPENDED'))
);

SELECT * FROM core.companies;

SELECT constraint_name, constraint_type FROM information_schema.table_constraints WHERE table_schema = 'core'
AND table_name = 'companies';


INSERT INTO core.companies(company_code, company_name, legal_name, status)
VALUES('NEXUS001', 'NexusERP Demo Company', 'NexusERP Demo Company', 'ACTIVE')
ON CONFLICT(company_code) DO NOTHING 
RETURNING *;


SELECT company_id, company_uuid, company_code, company_name, status, posteddatetime
FROM core.companies;


-- INSERT INTO core.companies(company_code, company_name, status)
-- VALUES('NEXUS001', 'Duplicate Test Company', 'ACTIVE');


SELECT company_id, company_uuid, company_code, company_name FROM core.companies;