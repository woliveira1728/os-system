# novitchnet-devops

Antes de tudo — clone este repositório localmente:
```bash
git git@github.com:woliveira1728/os-system.git
cd os-system.git
```

Repositório com orquestração (Docker Compose) e scripts para clonar e rodar os projetos frontend/backend.

## Requisitos
- Docker (>= 20.x)
- Docker Compose (v2) or `docker compose`
- Node.js (>= 18) e npm (necessários apenas para rodar/testar localmente dentro das pastas clonadas)
- Git
- Permissão para executar o script de inicialização (veja abaixo)

## Setup inicial (rápido)
1. Crie `.env` na raiz a variável `RELEASE=main`.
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
