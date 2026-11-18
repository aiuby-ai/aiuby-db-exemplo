CREATE TABLE pedidos (
  id bigserial PRIMARY KEY,
  cliente_id bigint NOT NULL REFERENCES clientes (id),
  total numeric(12, 2) NOT NULL
);
