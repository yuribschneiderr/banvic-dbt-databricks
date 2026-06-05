# 🏦 Banvic DBT + Databricks Bundles

Projeto dbt integrado com **Databricks Asset Bundles (DABs)** para transformação de dados do ERP Banvic.

## 📁 Estrutura do Projeto

```
banvic-dbt-databricks/
├── databricks.yml              # Configuração principal da bundle
├── dbt_profiles/
│   └── profiles.yml            # Conexão dbt ↔ Databricks
├── resources/
│   └── banvic_dbt_job.yml      # Definição do job Databricks
└── dbt/                        # Projeto dbt
    ├── dbt_project.yml
    ├── models/
    │   ├── staging/            # Staging models (fonte → renomeado)
    │   ├── intermediate/       # Modelos intermediários (dimensões/fatos)
    │   └── marts/              # Modelos finais (dim_*, fato_*)
    ├── macros/                 # Macros customizadas
    ├── seeds/                  # Dados estáticos
    └── tests/                  # Testes customizados
```

## 🚀 Setup Rápido

### Pré-requisitos
- [Databricks CLI v1.0+](https://docs.databricks.com/dev-tools/cli/install.html)
- Autenticação configurada: `databricks auth login --host https://dbc-56352174-c77f.cloud.databricks.com`

### Comandos da Bundle

```bash
# Validar configuração
databricks bundle validate

# Deploy para dev
databricks bundle deploy -t dev

# Executar o job dbt
databricks bundle run -t dev banvic_dbt_job

# Remover recursos deployados
databricks bundle destroy -t dev
```

## 🔧 Configuração Local (para rodar dbt localmente)

```bash
# Ativar ambiente
conda activate databricks_env

# Instalar dbt-databricks
pip install dbt-databricks

# Configurar token como variável de ambiente
$env:DATABRICKS_TOKEN = "dapi..."

# Rodar dbt localmente
cd dbt
dbt deps
dbt build --profiles-dir ../dbt_profiles
```

## 📊 Modelos

### Staging (`models/staging/`)
Transformações simples: renomear colunas, casting de tipos.
- `stg_erp__agencias` - Agências bancárias
- `stg_erp__clientes` - Clientes
- `stg_erp__colaboradores` - Colaboradores
- `stg_erp__contas` - Contas bancárias
- `stg_erp__localidades` - Localidades

### Intermediate (`models/intermediate/`)
Lógica de negócio para dimensões e fatos.
- `int_dimensao_agencias` - Dimensão agências
- `int_dimensao_clientes` - Dimensão clientes
- `int_dimensao_colaboradores` - Dimensão colaboradores
- `int_dimensao_contas` - Dimensão contas
- `int_dimensao_datas` - Dimensão datas
- `int_fato_contas` - Fato contas

### Marts (`models/marts/`)
Modelos finais consumidos por dashboards e análises.
- `dim_agencias`
- `dim_clientes`
- `dim_colaboradores`
- `dim_contas`

## 🌍 Ambientes

| Target | Schema | Uso |
|--------|--------|-----|
| `dev`  | `dev`  | Desenvolvimento e testes |
| `prod` | `prod` | Produção (a configurar) |
