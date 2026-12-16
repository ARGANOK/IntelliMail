CREATE TABLE mailbox_accounts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    provider VARCHAR(30) NOT NULL,
    provider_account_id VARCHAR(255) NOT NULL,
    email_address VARCHAR(320) NOT NULL,

    status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_mailbox_provider_account
        UNIQUE (provider, provider_account_id),

    CONSTRAINT chk_mailbox_account_status
        CHECK (status IN (
            'ACTIVE',
            'DISCONNECTED',
            'REAUTH_REQUIRED',
            'DISABLED'
        ))
);

CREATE INDEX idx_mailbox_accounts_email
    ON mailbox_accounts (email_address);

CREATE INDEX idx_mailbox_accounts_status
    ON mailbox_accounts (status);