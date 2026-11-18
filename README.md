# aiuby-db-exemplo

Exemplo público da AIUBY: changelog **Flyway** aplicado pelo runner da AIUBY (`aiuby-ci-runner`) com
GitOps de schema, uma branch por ambiente e volta automática quando um changeset falha.

## Como está organizado

- `db/migrations/V<versão>__<nome>.sql`: ida de cada versão.
- `db/migrations/U<versão>__<nome>.sql`: volta da mesma versão (exigida pelo portão do banco).
- Uma branch por ambiente: `db/dev` (desenvolvimento) e `db/prod` (produção). Promover é levar o commit
  de `db/dev` para `db/prod`; produção só aceita a versão que já foi aplicada em desenvolvimento.
- `db/falha`: um changeset que falha **de propósito**, para mostrar a volta automática do lote.

## Fluxo na AIUBY

1. O banco de cada ambiente é ligado à sua branch e à pasta `db/migrations`.
2. O runner, instalado do lado do cliente, lê a ponta da branch e devolve o plano com o hash do SQL.
3. Outra pessoa que administra aprova conferindo o hash do plano.
4. O runner busca o mesmo commit, confere o hash e aplica. Se uma versão falhar, desfaz as que já entraram
   no lote, em ordem inversa, com os scripts `U`.

A conexão do banco fica só na máquina do runner (`AIUBY_DB_<BANCO>`); a AIUBY não guarda credencial.
