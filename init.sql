-- ATLAS Database Schema
-- Run once on fresh PostgreSQL instance

-- Leads table
CREATE TABLE IF NOT EXISTS leads (
    id SERIAL PRIMARY KEY,
    external_id VARCHAR(100) UNIQUE,
    client_id VARCHAR(100) NOT NULL,
    name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(20),
    address TEXT,
    message TEXT,
    source VARCHAR(100),
    
    -- Enrichment
    property_type VARCHAR(50),
    urgency VARCHAR(50),
    estimated_job_size VARCHAR(50),
    geographic_zone VARCHAR(100),
    
    -- Qualification
    score INTEGER DEFAULT 0,
    tier VARCHAR(20) DEFAULT 'cold',
    priority INTEGER DEFAULT 5,
    
    -- Compliance
    consent_timestamp TIMESTAMP,
    consent_method VARCHAR(100),
    suppressed BOOLEAN DEFAULT FALSE,
    suppression_date TIMESTAMP,
    suppression_reason VARCHAR(100),
    
    -- Pipeline status
    current_stage VARCHAR(100) DEFAULT 'initiated',
    outreach_sent BOOLEAN DEFAULT FALSE,
    outreach_channel VARCHAR(20),
    outreach_sent_at TIMESTAMP,
    appointment_booked BOOLEAN DEFAULT FALSE,
    appointment_at TIMESTAMP,
    quote_sent BOOLEAN DEFAULT FALSE,
    payment_received BOOLEAN DEFAULT FALSE,
    payment_amount DECIMAL(10, 2),
    
    -- Timestamps
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Clients table (contractor clients)
CREATE TABLE IF NOT EXISTS clients (
    id SERIAL PRIMARY KEY,
    external_id VARCHAR(100) UNIQUE,
    business_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    timezone VARCHAR(100) DEFAULT 'America/Chicago',
    calendar_id VARCHAR(255),
    stripe_account_id VARCHAR(255),
    plan VARCHAR(50) DEFAULT 'foundation',
    leads_this_month INTEGER DEFAULT 0,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Opt-out log
CREATE TABLE IF NOT EXISTS opt_out_log (
    id SERIAL PRIMARY KEY,
    lead_id INTEGER REFERENCES leads(id),
    phone VARCHAR(20),
    opt_out_method VARCHAR(50),
    keyword_used VARCHAR(50),
    processed_at TIMESTAMP DEFAULT NOW(),
    confirmation_sent BOOLEAN DEFAULT FALSE
);

-- Message log
CREATE TABLE IF NOT EXISTS message_log (
    id SERIAL PRIMARY KEY,
    lead_id INTEGER REFERENCES leads(id),
    channel VARCHAR(20),
    direction VARCHAR(10),  -- inbound | outbound
    content TEXT,
    sid VARCHAR(100),  -- Twilio message SID
    sent_at TIMESTAMP DEFAULT NOW(),
    delivered BOOLEAN DEFAULT FALSE
);

-- Indexes
CREATE INDEX IF NOT EXISTS idx_leads_client_id ON leads(client_id);
CREATE INDEX IF NOT EXISTS idx_leads_tier ON leads(tier);
CREATE INDEX IF NOT EXISTS idx_leads_suppressed ON leads(suppressed);
CREATE INDEX IF NOT EXISTS idx_leads_created_at ON leads(created_at);
CREATE INDEX IF NOT EXISTS idx_message_log_lead_id ON message_log(lead_id);

SELECT 'ATLAS schema initialized successfully' AS status;
