CREATE TABLE ethscriptions (
	ethscription_id TEXT PRIMARY KEY,
	tx_hash TEXT NOT NULL,
	creator_address TEXT NOT NULL,
	current_owner_address TEXT NOT NULL,
	content_hash TEXT NOT NULL,
	content_uri TEXT,
	mime_type TEXT,
	block_number BIGINT NOT NULL,
	timestamp TIMESTAMPTZ NOT NULL
);

CREATE TABLE transfers (
	id BIGSERIAL PRIMARY KEY,
	ethscription_id TEXT NOT NULL,
	from_address TEXT,
	to_address TEXT NOT NULL,
	tx_hash TEXT NOT NULL,
	block_number BIGINT NOT NULL,
	timestamp TIMESTAMPTZ NOT NULL
);

ALTER TABLE transfers
ADD CONSTRAINT fk_transfers_ethscription
FOREIGN KEY (ethscription_id)
REFERENCES ethscriptions(ethscription_id);

CREATE INDEX idx_ethscriptions_current_owner
ON ethscriptions(current_owner_address);

CREATE INDEX idx_ethscriptions_content_hash
ON ethscriptions(content_hash);

CREATE INDEX idx_transfers_ethscription
ON transfers(ethscription_id);

