ALTER TABLE clientes ADD COLUMN email text;
CREATE UNIQUE INDEX clientes_email_uq ON clientes (email);
