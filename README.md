# Assistente de Vendas de Perfumes

Aplicação web mobile-first para ajudar vendedores a entender o que o cliente procura e apresentar perfumes do catálogo da loja com recomendações simples e explicáveis.

Este README é o documento de acompanhamento do projeto. As tarefas podem ser marcadas com `[x]` conforme forem concluídas.

## Problema

Durante o atendimento, pode ser difícil entender as preferências do cliente e explicar as diferenças entre perfumes. O sistema deve apoiar o vendedor com perguntas rápidas, informações organizadas e sugestões relevantes do catálogo disponível na loja.

## Objetivo do MVP

Permitir que um vendedor, usando o celular, informe algumas preferências do cliente e receba até três sugestões de perfumes disponíveis, acompanhadas de uma explicação para cada recomendação.

## Usuário inicial

- Um vendedor de uma loja de perfumes árabes.
- O MVP será validado inicialmente na loja onde o projeto surgiu.

## Requisitos funcionais

- **RF01 — Consultar catálogo:** exibir perfumes e suas apresentações com marca, nome, volume, notas, inspiração ou relação semelhante e preço de venda no atacado.
- **RF02 — Buscar e filtrar:** permitir localizar perfumes do catálogo durante o atendimento.
- **RF03 — Informar preferências:** permitir selecionar perfis olfativos desejados pelo cliente.
- **RF04 — Recomendar perfumes:** apresentar até três perfumes compatíveis que façam parte do catálogo da loja.
- **RF05 — Explicar recomendações:** indicar de forma breve quais preferências ou características levaram à sugestão.
- **RF06 — Respeitar disponibilidade:** não recomendar como disponível um produto que esteja indisponível.

## Fluxo inicial do atendimento

O fluxo funciona como um roteiro para o vendedor. A pergunta aparece na tela para que ele a leia ou adapte durante a conversa; o cliente não precisa operar o celular.

1. O vendedor toca em **Iniciar atendimento**.
2. A tela pergunta qual perfil olfativo o cliente procura. O vendedor pode selecionar um ou mais perfis: fresco, frutado, doce/gourmand, amadeirado, floral ou especiado.
3. A tela também oferece **Não sei** ou **Estou aberto a sugestões**, para não bloquear quem ainda não sabe descrever sua preferência.
4. O vendedor toca em **Ver sugestões** e recebe até três perfumes compatíveis, com uma explicação breve para cada resultado.
5. O vendedor pode voltar e ajustar as preferências.

O MVP começa com uma pergunta para manter o atendimento rápido. Perguntas sobre ocasião ou intensidade ficam para depois, quando essas características estiverem registradas no catálogo e puderem influenciar as recomendações.

## Requisitos não funcionais

- **RNF01 — Mobile-first:** priorizar uma interface fácil de usar em telas de celular.
- **RNF02 — Recomendações explicáveis:** começar com critérios claros e regras simples, sem depender de IA.
- **RNF03 — Dados consistentes:** usar informações compartilhadas e padronizadas para marcas, perfumes, notas, referências e perfis.
- **RNF04 — Separação dos dados da loja:** preço e disponibilidade são próprios da loja e não fazem parte do cadastro compartilhado do perfume.

## Escopo

### Incluído no MVP

- Uma loja e um fluxo principal de atendimento.
- Catálogo inicial de 10 a 20 perfumes, começando pela amostra revisada de 12 produtos.
- Carregamento inicial do catálogo e dos dados da loja por seed/importação controlada; sem rotas ou telas de CRUD de perfumes.
- Perfis olfativos controlados: fresco, frutado, doce/gourmand, amadeirado, floral e especiado.
- Recomendações baseadas em regras simples e etiquetas olfativas revisáveis.
- Preço de venda no atacado, conforme informado pela loja.
- Disponibilidade disponível/indisponível no catálogo da loja; o MVP não controla quantidade em estoque.

### Fora do MVP, por enquanto

- Cadastro de várias empresas, contas e permissões.
- Pagamentos ou planos de assinatura.
- Aplicativo nativo para Android ou iOS.
- Recomendações geradas por IA.
- Integração automática com sistemas de estoque ou fornecedores.
- Histórico de clientes e armazenamento de dados pessoais.
- Importação automática de catálogos externos.
- Painel administrativo completo para criar, editar e remover perfumes compartilhados.

## Decisões de domínio já tomadas

- O cadastro descritivo dos perfumes será compartilhado e padronizado.
- Cada perfume será um registro individual no PostgreSQL; o conjunto desses registros forma o catálogo.
- O catálogo de teste será carregado inicialmente por seed/importação controlada; não haverá cadastro público de perfumes no MVP.
- Uma loja seleciona as apresentações que comercializa, sem duplicar o cadastro compartilhado da fragrância.
- Um perfume pode ter várias apresentações comerciais, por exemplo, frascos de 50 ml e 100 ml.
- Preço de venda no atacado e disponibilidade pertencem à relação entre a loja e a apresentação.
- O MVP registra apenas se o produto está disponível; não controla quantidades em estoque.
- Notas são registros relacionados ao perfume, cada uma com seu nome e etapa (topo, coração ou fundo).
- Os perfis olfativos são uma lista controlada; `Perfume_Perfil` associa os perfumes aos perfis sem repetir o nome do perfil em cada perfume.
- A relação com outro perfume deve indicar seu tipo: inspiração, semelhante ou autoral. Esses conceitos não devem ser tratados como equivalentes.
- Para referências de inspiração/semelhança, o nome é obrigatório e a marca é opcional quando a fonte não a informa; para uma fragrância autoral, não há perfume de referência.
- O volume será registrado na apresentação comercial, não diretamente na fragrância.
- Para a primeira carga do catálogo de teste, usar 100 ml como suposição para todos os produtos, conforme decisão inicial do projeto. Esse valor não foi confirmado individualmente nas fichas do PDF e deve ser corrigido se algum produto for identificado com outro volume.
- Os dados iniciais ficarão em `prisma/seed-data.ts`; `prisma/seed.ts` será responsável por persistir as relações no PostgreSQL.
- Os itens iniciais serão marcados como disponíveis apenas para desenvolvimento/demonstração; a disponibilidade real deve ser revisada antes do uso na loja.
- A amostra de 12 perfumes transcrita do PDF foi aprovada para servir de base de teste.
- As etiquetas olfativas iniciais foram aceitas como rascunho do MVP; devem ser validadas com a experiência de venda antes de orientar recomendações reais.
- O catálogo pode ser carregado inicialmente por dados de seed/importação. JSON pode ser um formato de entrada; PostgreSQL será a base usada pela aplicação.
- Seed é estratégia de carga inicial e desenvolvimento; para uso operacional contínuo, preço e disponibilidade precisarão de um mecanismo simples de atualização, a ser priorizado após validar o fluxo principal.

## Modelo conceitual atual

```text
MARCA 1 ─── N PERFUME
PERFUME 1 ─── N NOTA_DO_PERFUME
PERFUME 1 ─── N REFERENCIA
PERFUME N ─── N PERFIL_OLFATIVO
PERFUME 1 ─── N APRESENTACAO
LOJA 1 ─── N ITEM_CATALOGO N ─── 1 APRESENTACAO
```

Entidades conceituais:

- **Marca:** nome da marca.
- **Perfume:** fragrância compartilhada, identificada por marca e nome.
- **Apresentação:** formato comercial de uma fragrância, incluindo volume; uma fragrância pode ter vários tamanhos.
- **Nota do perfume:** nota e etapa (topo, coração ou fundo).
- **Referência:** tipo da relação e perfume/marca de referência, quando aplicável.
- **Perfil olfativo:** uma das categorias controladas do MVP.
- **Loja:** loja que utiliza o catálogo.
- **Perfume_Perfil:** associação muitos-para-muitos entre perfumes e perfis olfativos.
- **Item do catálogo:** associação entre loja e apresentação, com preço de venda no atacado e disponibilidade.

O arquivo [prisma/schema.prisma](./prisma/schema.prisma) contém um rascunho para revisão. Ainda não foi validado pelo Prisma CLI, migrado ou aplicado a um banco.

## Dicionário de dados conceitual

Este dicionário descreve os dados necessários sem definir tipos de banco ou sintaxe Prisma.

| Entidade | Campos e regras conceituais |
|---|---|
| Marca | Identificador e nome; nome obrigatório. |
| Perfume | Identificador, marca e nome da fragrância; marca e nome obrigatórios. Os dados olfativos compartilhados pertencem a esta entidade. |
| Apresentação | Identificador, perfume e volume; representa um tamanho comercial da fragrância. A carga inicial assume 100 ml para todos os produtos, com correção caso seja identificado algum volume diferente. |
| Nota do Perfume | Identificador, perfume, etapa e nome da nota; todos obrigatórios. Etapa limitada a topo, coração ou fundo. Não repetir a mesma nota na mesma etapa do mesmo perfume. |
| Referência | Identificador, perfume, tipo, nome e marca da referência quando aplicável. Tipo obrigatório: inspiração, semelhante ou autoral. Nome obrigatório para inspiração e semelhante; marca opcional se não constar na fonte. Nome e marca não se aplicam para autoral. Um perfume pode ter mais de uma referência. |
| Perfil Olfativo | Identificador e nome da categoria controlada; nome obrigatório. |
| Perfume_Perfil | Liga perfume e perfil; ambos obrigatórios e o mesmo par não pode se repetir. |
| Loja | Identificador e nome; nome obrigatório. |
| Item do Catálogo | Identificador, loja, apresentação, preço de venda no atacado e disponibilidade; todos obrigatórios. Preço não pode ser negativo. Disponibilidade indica disponível ou indisponível, sem quantidade de estoque. |

As categorias de perfil olfativo também devem ter nomes padronizados, sem duplicatas: fresco, frutado, doce/gourmand, amadeirado, floral e especiado. Uma mesma loja não deve cadastrar duas vezes a mesma apresentação; a regra de unicidade exata será definida no schema.

## Tecnologias escolhidas para o projeto

- Backend: Node.js, TypeScript e Fastify.
- Banco de dados: PostgreSQL 17 em Docker Compose para desenvolvimento local.
- ORM: Prisma ORM 7.10.1; o rascunho do schema já foi validado pelo CLI.
- Gerenciador de pacotes: pnpm.
- Frontend: React com TypeScript, responsivo e mobile-first.
- Formato inicial sugerido: aplicação web; avaliar PWA depois de validar o uso.

## Ambiente local: PostgreSQL com Docker

1. Copie `.env.example` para `.env`. O arquivo `.env` é local e ignorado pelo Git.
2. Inicie o banco com `docker compose up -d db`.
3. Confira o estado com `docker compose ps`; o serviço deve aparecer como `healthy`.
4. Valide o schema com `pnpm prisma:validate`.
5. Crie ou aplique mudanças de schema no banco local com `pnpm exec prisma migrate dev --name migration_name`.
6. Gere o cliente com `pnpm prisma:generate` quando necessário.

O Compose publica a porta somente em `127.0.0.1` e guarda os dados no volume `postgres_data`. `docker compose down` para e remove o container, mas preserva o volume. **`docker compose down -v` apaga também o volume e os dados locais; use apenas se quiser resetar o banco intencionalmente.**

O valor de senha em `.env.example` é apenas um placeholder: substitua-o no `.env` local. Nunca reutilize credenciais de desenvolvimento em ambientes públicos ou de produção.
O Prisma Client gerado fica em `generated/prisma/`, fora de `src/`, e é ignorado pelo Git. Importe-o desse caminho no código da aplicação.

## Etapas e tarefas

### Etapa 1 — Descoberta e recorte do MVP

- [x] Definir o problema que o produto resolve.
- [x] Definir o vendedor como usuário inicial.
- [x] Delimitar o MVP para uma loja e uso no celular.
- [x] Definir que o MVP apresenta até três sugestões explicadas.
- [x] Definir os seis perfis olfativos iniciais.
- [x] Analisar e aprovar uma amostra de 12 perfumes do catálogo da loja.
- [x] Criar o modelo conceitual visual das entidades e relações.
- [x] Revisar e aprovar o fluxo inicial de perguntas do atendimento.

### Etapa 2 — Modelagem de dados

- [x] Revisar as entidades e os relacionamentos conceituais.
- [x] Definir campos obrigatórios, opcionais e restrições conceituais.
- [x] Decidir como representar preço e disponibilidade no MVP (preço de venda no atacado e disponível/indisponível, sem quantidade).
- [x] Separar a fragrância compartilhada da apresentação comercial para suportar tamanhos com preços/disponibilidades próprios.
- [x] Revisar e aprovar o rascunho do schema Prisma em `prisma/schema.prisma`.
- [x] Validar o schema com Prisma CLI; nenhuma migração foi criada ou aplicada.
- [x] Definir o formato inicial do seed: dados tipados em `prisma/seed-data.ts`, persistidos por `prisma/seed.ts`.

### Etapa 3 — Preparação do projeto

- [ ] Confirmar a stack e a estrutura inicial de pastas.
- [ ] Criar a aplicação Fastify com TypeScript.
- [x] Configurar PostgreSQL local com Docker Compose.
- [x] Integrar Prisma e executar a primeira migração local.
- [ ] Criar e executar os arquivos de seed com os dados de teste aprovados.
- [ ] Conferir que os dados carregados correspondem à amostra aprovada.

### Etapa 4 — Catálogo e recomendações

- [ ] Criar endpoints para consultar o catálogo.
- [ ] Implementar busca e filtros necessários ao atendimento.
- [ ] Implementar as regras simples de compatibilidade.
- [ ] Retornar até três resultados com razões legíveis para cada sugestão.
- [ ] Testar as recomendações com cenários representativos.

### Etapa 5 — Interface mobile-first

- [ ] Criar a interface React para consultar perfumes.
- [ ] Criar o fluxo curto de perguntas/preferências.
- [ ] Exibir sugestões, explicações, notas, referência e preço.
- [ ] Validar usabilidade no celular durante atendimentos.

### Etapa 6 — Validação e evolução

- [ ] Usar o MVP em atendimentos reais.
- [ ] Registrar feedback de vendedores sem coletar dados pessoais desnecessários.
- [ ] Ajustar perguntas, etiquetas e regras com base no uso.
- [ ] Avaliar se há evidência para evoluir para SaaS multiempresa.
- [ ] Priorizar funcionalidades futuras com base no feedback.

## Próxima tarefa

Criar os arquivos tipados de dados e o script de seed, então carregar e conferir os 12 perfumes no banco. A disponibilidade marcada como verdadeira é apenas para desenvolvimento até ser revisada na loja.

## Como atualizar o acompanhamento

Marque uma tarefa concluída trocando `[ ]` por `[x]`. Se uma decisão mudar, atualize também as seções de escopo ou decisões de domínio para manter este documento alinhado com o projeto.
