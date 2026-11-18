-- Falha de propósito: a coluna não existe. O runner deve desfazer V3, V2 e V1 deste lote.
ALTER TABLE pedidos RENAME COLUMN coluna_que_nao_existe TO valor;
