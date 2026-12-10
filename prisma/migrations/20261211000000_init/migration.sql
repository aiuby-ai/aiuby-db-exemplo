-- CreateTable
CREATE TABLE "prova_cliente" (
    "id" SERIAL NOT NULL,
    "nome" TEXT NOT NULL,
    "criado_em" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "prova_cliente_pkey" PRIMARY KEY ("id")
);
