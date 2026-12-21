
PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS violations;
DROP TABLE IF EXISTS inspections;
DROP TABLE IF EXISTS establishments;
DROP TABLE IF EXISTS violation_codes;

CREATE TABLE establishments (
 est_id TEXT PRIMARY KEY, name TEXT, address TEXT, borough TEXT,
 zip_code TEXT, cuisine TEXT,
 group_outlets INTEGER CHECK (group_outlets IS NULL OR group_outlets >= 1),
 permit_date TEXT
);
CREATE TABLE inspections (
 inspection_id TEXT PRIMARY KEY,
 est_id TEXT NOT NULL,
 inspection_date TEXT NOT NULL,
 inspection_year INTEGER NOT NULL CHECK (inspection_year BETWEEN 1900 AND 2200),
 inspection_month INTEGER NOT NULL CHECK (inspection_month BETWEEN 1 AND 12),
 inspection_type TEXT, action TEXT,
 score REAL CHECK (score IS NULL OR score >= 0),
 grade TEXT,
 FOREIGN KEY (est_id) REFERENCES establishments(est_id)
);
CREATE TABLE violation_codes (
 violation_code TEXT PRIMARY KEY, description TEXT, category TEXT,
 is_critical TEXT, points REAL
);
CREATE TABLE violations (
 violation_id TEXT PRIMARY KEY,
 inspection_id TEXT NOT NULL,
 violation_code TEXT NOT NULL,
 critical_flag INTEGER NOT NULL CHECK (critical_flag IN (0,1)),
 FOREIGN KEY (inspection_id) REFERENCES inspections(inspection_id),
 FOREIGN KEY (violation_code) REFERENCES violation_codes(violation_code)
);
CREATE INDEX idx_inspections_est ON inspections(est_id);
CREATE INDEX idx_violations_inspection ON violations(inspection_id);
CREATE INDEX idx_violations_code ON violations(violation_code);
