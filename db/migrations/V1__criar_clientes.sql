CREATE TABLE clientes (
  id bigserial PRIMARY KEY,
  nome text NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now()
);
