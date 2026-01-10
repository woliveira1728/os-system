# OS System - Repositório de Infraestrutura

Repositório central de orquestração e infraestrutura do **OS System** — um sistema completo de gerenciamento de ordens de serviço com autenticação, checklist, fotos e rastreamento de status.

## Arquitetura do Sistema

O OS System é composto por três repositórios principais:

- **[Backend API](https://github.com/woliveira1728/os-system-backend)** — Servidor Fastify com Prisma ORM, autenticação JWT, e endpoints para gerenciamento de ordens, checklist e fotos
- **[Frontend Web](https://github.com/woliveira1728/os-system-frontend)** — Aplicação Next.js 14 com interface responsiva para criação, edição, exclusão e acompanhamento de ordens de serviço
- **Infraestrutura** (este repositório) — Orquestração com Docker Compose, variáveis de ambiente e scripts de inicialização

## Começando

Antes de tudo — clone este repositório localmente:
```bash
git clone git@github.com:woliveira1728/os-system.git
cd os-system
```

Este repositório contém a orquestração (Docker Compose) e scripts para clonar automaticamente os projetos backend e frontend.

## Requisitos
- Docker (>= 20.x)
- Docker Compose (v2) or `docker compose`
- Node.js (>= 20) e npm (necessários apenas para rodar/testar localmente dentro das pastas clonadas)
- Git
- Permissão para executar o script de inicialização (veja abaixo)

## Setup inicial (rápido)
1. Crie `.env` na raiz, copie e cole as variáveis abaixo:
   ```
   RELEASE=main

   DATABASE_URL="postgresql://postgres:postgres@os-system-db:5432/ossystemdb?schema=public"

   JWT_SECRET="0de99a1fd7499661a2f4ee8ca298ced44c3d0f707523d5c63f47962288809c8f"

   API_PORT=4000
   HOST=0.0.0.0

   NEXT_PUBLIC_API_URL="http://localhost:4000/api"
   ```
2. Marque `init.sh` como executável (necessário para clonar os repositórios backend/frontend):
   ```bash
   chmod +x ./init.sh
   ```
3. Execute o script para clonar os repositórios (usa `RELEASE` definido em `.env`):
   ```bash
   ./init.sh
   ```

   O script `init.sh` usa as variáveis definidas em `.env` (p.ex. `RELEASE`) para clonar os repositórios de `./backend` e `./frontend`.


## Rodando com Docker Compose
 Suba os serviços:
   ```bash
   docker compose up -d --build
   ```

## Licença

MIT