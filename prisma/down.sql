-- Volta da migração 20261211000000_init (usada pelo rollback do db_migrate na prova).
DROP TABLE IF EXISTS "prova_prisma"."prova_cliente";
DELETE FROM "prova_prisma"."_prisma_migrations" WHERE migration_name = '20261211000000_init';
