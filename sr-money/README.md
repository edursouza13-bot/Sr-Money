# SR MONEY
Aplicativo web estático, em português, sem etapa de build.

## Teste local
Execute `python -m http.server 8000` nesta pasta e abra http://localhost:8000. Sem configuração, os dados ficam no localStorage do navegador. Não use esse modo em computador compartilhado.

## Supabase
1. Crie um projeto no Supabase e execute supabase.sql no SQL Editor uma única vez.
2. Em config.js, preencha url e anonKey com a URL do projeto e a chave pública anon/publishable. Nunca use service_role.
3. Habilite autenticação por email e configure Site URL e redirect URLs para o endereço publicado. Crie sua conta pelo botão Conta / sincronização. Para uso estritamente pessoal, desabilite novos cadastros após criar sua conta.
4. Os dados locais de demonstração não são migrados automaticamente para a nuvem. Exporte antes de mudar de modo.

## Vercel
Envie a pasta para um repositório Git e importe no Vercel. Framework preset Other, sem build command, output directory raiz (.). Publique. Não é necessário instalar dependências.

## Regras
Compras entram no mês da compra e parcelas nos meses seguintes; não calcula fechamento real da fatura. Informe valor total incluindo juros. Contas recorrentes são previsões mensais; não registre a mesma conta também como compra. Saldo é orçamento estimado, não saldo bancário. Aportes registrados reduzem o saldo; sugestão de reserva não é descontada até registrar aporte. Não há conexão bancária. Exportação JSON disponível; importação não implementada. Sincronização usa documento único por usuário: evite editar simultaneamente em dispositivos diferentes.
