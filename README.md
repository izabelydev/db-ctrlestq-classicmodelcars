# Banco de dados DBNCTRLESTQ - Controle de Estoque
## Padronizado conforme Manual de Padrões e Normas para Administração de Dados

### Índice da documentacao

1. [🧩 Requisitos](#-requisitos)
2. [📋 Documentação das Colunas por Tabela](#-documentação-das-colunas-por-tabela)
   - [📊 tb_lin_prd — Linhas de Produto](#-tabela-tb_lin_prd-linhas-de-produto)
   - [📦 tb_prd — Produtos](#-tabela-tb_prd-produtos)
   - [🏢 tb_esc — Escritórios](#-tabela-tb_esc-escritórios)
   - [👥 tb_fun — Funcionários](#-tabela-tb_fun-funcionários)
   - [👨‍💼 tb_cli — Clientes](#-tabela-tb_cli-clientes)
   - [💰 tb_pag — Pagamentos](#-tabela-tb_pag-pagamentos)
   - [📋 tb_ped — Pedidos](#-tabela-tb_ped-pedidos)
   - [📑 tb_dtl_ped — Detalhes do Pedido](#-tabela-tb_dtl_ped-detalhes-do-pedido)
3. [🔑 Legenda das Siglas Utilizadas](#-legenda-das-siglas-utilizadas)

---

## 🧩 Requisitos

Requisito 1 - No MySQL Server ou DBeaver criar o banco de dados dbnctrlestq

Requisito 2 - Executar scripts da pasta 'scripts' na ordem como estão

## 📋 Documentação das Colunas por Tabela

### 📊 Tabela: tb_lin_prd (Linhas de Produto)

| Coluna        | Descrição                                 | Tipo            | Obrigatório | Chave       |
| ------------- | ----------------------------------------- | --------------- | ----------- | ----------- |
| `lin_cd_pk`   | Código único da linha de produto          | `VARCHAR(50)`   | ✅           | 🔑 Primária |
| `lin_ds_txt`  | Descrição textual da linha de produto     | `VARCHAR(4000)` | ❌           | -           |
| `lin_ds_html` | Descrição em HTML da linha de produto     | `MEDIUMTEXT`    | ❌           | -           |
| `lin_im`      | Imagem representativa da linha de produto | `MEDIUMBLOB`    | ❌           | -           |

### 📦 Tabela: tb_prd (Produtos)

| Coluna             | Descrição                               | Tipo            | Obrigatório | Chave          |
| ------------------ | --------------------------------------- | --------------- | ----------- | -------------- |
| `prd_cd_pk`        | Código único do produto                 | `VARCHAR(15)`   | ✅           | 🔑 Primária    |
| `prd_nm`           | Nome do produto                         | `VARCHAR(70)`   | ✅           | -              |
| `prd_lin_cd_pk_fk` | Chave estrangeira para linha de produto | `VARCHAR(50)`   | ✅           | 🔗 Estrangeira |
| `prd_sc`           | Escala do produto                       | `VARCHAR(10)`   | ✅           | -              |
| `prd_for`          | Fornecedor do produto                   | `VARCHAR(50)`   | ✅           | -              |
| `prd_ds`           | Descrição detalhada do produto          | `TEXT`          | ✅           | -              |
| `prd_qt_est`       | Quantidade disponível em estoque        | `SMALLINT(6)`   | ✅           | -              |
| `prd_vl_comp`      | Preço de compra do produto              | `DECIMAL(10,2)` | ✅           | -              |
| `prd_vl_vend`      | Preço de venda do produto               | `DECIMAL(10,2)` | ✅           | -              |


### 🏢 Tabela: tb_esc (Escritórios)

| Coluna        | Descrição                                | Tipo          | Obrigatório | Chave       |
| ------------- | ---------------------------------------- | ------------- | ----------- | ----------- |
| `esc_cd_pk`   | Código único do escritório               | `VARCHAR(10)` | ✅           | 🔑 Primária |
| `esc_cid`     | Cidade onde o escritório está localizado | `VARCHAR(50)` | ✅           | -           |
| `esc_tel`     | Telefone do escritório                   | `VARCHAR(50)` | ✅           | -           |
| `esc_end_ln1` | Endereço principal                       | `VARCHAR(50)` | ✅           | -           |
| `esc_end_ln2` | Complemento do endereço                  | `VARCHAR(50)` | ❌           | -           |
| `esc_est`     | Estado                                   | `VARCHAR(50)` | ❌           | -           |
| `esc_pais`    | País                                     | `VARCHAR(50)` | ✅           | -           |
| `esc_cep`     | Código postal                            | `VARCHAR(15)` | ✅           | -           |
| `esc_ter`     | Território de atuação                    | `VARCHAR(10)` | ✅           | -           |


### 👥 Tabela: tb_fun (Funcionários)

| Coluna             | Descrição                         | Tipo           | Obrigatório | Chave          |
| ------------------ | --------------------------------- | -------------- | ----------- | -------------- |
| `fun_cd_pk`        | Código único do funcionário       | `INT`          | ✅           | 🔑 Primária    |
| `fun_nm_sob`       | Sobrenome do funcionário          | `VARCHAR(50)`  | ✅           | -              |
| `fun_nm`           | Nome do funcionário               | `VARCHAR(50)`  | ✅           | -              |
| `fun_ext`          | Extensão telefônica               | `VARCHAR(10)`  | ✅           | -              |
| `fun_eml`          | E-mail do funcionário             | `VARCHAR(100)` | ✅           | -              |
| `fun_esc_cd_pk_fk` | Chave estrangeira para escritório | `VARCHAR(10)`  | ✅           | 🔗 Estrangeira |
| `fun_fun_cd_pk_fk` | Chave estrangeira para supervisor | `INT`          | ❌           | 🔗 Estrangeira |
| `fun_crg`          | Cargo do funcionário              | `VARCHAR(50)`  | ✅           | -              |


#### 👨‍💼 Tabela: tb_cli (Clientes)

| Coluna             | Descrição                                   | Tipo            | Obrigatório | Chave          |
| ------------------ | ------------------------------------------- | --------------- | ----------- | -------------- |
| `cli_cd_pk`        | Código único do cliente                     | `INT`           | ✅           | 🔑 Primária    |
| `cli_nm`           | Nome/Razão Social                           | `VARCHAR(50)`   | ✅           | -              |
| `cli_nm_sob_ctt`   | Sobrenome do contato                        | `VARCHAR(50)`   | ✅           | -              |
| `cli_nm_ctt`       | Nome do contato                             | `VARCHAR(50)`   | ✅           | -              |
| `cli_tel`          | Telefone do cliente                         | `VARCHAR(50)`   | ✅           | -              |
| `cli_end_ln1`      | Endereço principal                          | `VARCHAR(50)`   | ✅           | -              |
| `cli_end_ln2`      | Complemento do endereço                     | `VARCHAR(50)`   | ❌           | -              |
| `cli_cid`          | Cidade                                      | `VARCHAR(50)`   | ✅           | -              |
| `cli_est`          | Estado                                      | `VARCHAR(50)`   | ❌           | -              |
| `cli_cep`          | Código postal                               | `VARCHAR(15)`   | ❌           | -              |
| `cli_pais`         | País                                        | `VARCHAR(50)`   | ✅           | -              |
| `cli_fun_cd_pk_fk` | Chave estrangeira para vendedor responsável | `INT`           | ❌           | 🔗 Estrangeira |
| `cli_vl_lim_cred`  | Limite de crédito                           | `DECIMAL(10,2)` | ❌           | -              |


### 💰 Tabela: tb_pag (Pagamentos)

| Coluna             | Descrição                                   | Tipo            | Obrigatório | Chave          |
| ------------------ | ------------------------------------------- | --------------- | ----------- | -------------- |
| `pag_cli_cd_pk_fk` | Chave estrangeira para cliente              | `INT`           | ✅           | 🔗 Estrangeira |
| `pag_nr_chq`       | Número do cheque/identificação do pagamento | `VARCHAR(50)`   | ✅           | 🔑 Primária    |
| `pag_dt`           | Data do pagamento                           | `DATE`          | ✅           | -              |
| `pag_vl`           | Valor do pagamento                          | `DECIMAL(10,2)` | ✅           | -              |


### 📋 Tabela: tb_ped (Pedidos)

| Coluna             | Descrição                      | Tipo          | Obrigatório | Chave          |
| ------------------ | ------------------------------ | ------------- | ----------- | -------------- |
| `ped_cd_pk`        | Código único do pedido         | `INT`         | ✅           | 🔑 Primária    |
| `ped_dt`           | Data de realização do pedido   | `DATE`        | ✅           | -              |
| `ped_dt_req`       | Data de entrega requerida      | `DATE`        | ✅           | -              |
| `ped_dt_env`       | Data de envio real             | `DATE`        | ❌           | -              |
| `ped_st`           | Status do pedido               | `VARCHAR(15)` | ✅           | -              |
| `ped_coment`       | Comentários sobre o pedido     | `TEXT`        | ❌           | -              |
| `ped_cli_cd_pk_fk` | Chave estrangeira para cliente | `INT`         | ✅           | 🔗 Estrangeira |


### 📑 Tabela: tb_dtl_ped (Detalhes do Pedido)

| Coluna             | Descrição                      | Tipo            | Obrigatório | Chave          |
| ------------------ | ------------------------------ | --------------- | ----------- | -------------- |
| `dtl_ped_cd_pk_fk` | Chave estrangeira para pedido  | `INT`           | ✅           | 🔗 Estrangeira |
| `dtl_prd_cd_pk_fk` | Chave estrangeira para produto | `VARCHAR(15)`   | ✅           | 🔗 Estrangeira |
| `dtl_qt_ped`       | Quantidade pedida              | `INT`           | ✅           | -              |
| `dtl_vl_und`       | Preço unitário                 | `DECIMAL(10,2)` | ✅           | -              |
| `dtl_nr_lin`       | Número da linha no pedido      | `SMALLINT(6)`   | ✅           | -              |


### 🔑 Legenda das Siglas Utilizadas

| Sigla  | Significado                     | Exemplo            |
| ------ | ------------------------------- | ------------------ |
| `cd`   | Código                          | `prd_cd_pk`        |
| `nm`   | Nome                            | `prd_nm`           |
| `ds`   | Descrição                       | `prd_ds`           |
| `vl`   | Valor                           | `prd_vl_comp`      |
| `qt`   | Quantidade                      | `prd_qt_est`       |
| `dt`   | Data                            | `ped_dt`           |
| `pk`   | Primary Key (Chave Primária)    | `prd_cd_pk`        |
| `fk`   | Foreign Key (Chave Estrangeira) | `prd_lin_cd_pk_fk` |
| `est`  | Estoque                         | `prd_qt_est`       |
| `comp` | Compra                          | `prd_vl_comp`      |
| `vend` | Venda                           | `prd_vl_vend`      |
| `end`  | Endereço                        | `esc_end_ln1`      |
| `tel`  | Telefone                        | `esc_tel`          |
| `eml`  | E-mail                          | `fun_eml`          |


### 📝 Observação

Conforme o **Manual IBRAM** (página 13), a nomenclatura de chaves estrangeiras deve seguir o padrão:

[acrônimo_tabela_atual] + _ + [acrônimo_tabela_origem] + _ + [acrônimo_campo_origem] + _ + [pk] + _ + [fk]


#### 📘 Exemplo do manual:

**Significado da coluna vrd_aim_cd_pk_fk:**

| Parte               | Descrição                                        | Exemplo        |
| ------------------- | ------------------------------------------------ | --------------- |
| `vrd`               | Tabela atual (vereda)                            | `vrd`           |
| `aim`               | Tabela de origem (area_imovel)                   | `aim`           |
| `cd`                | Campo de origem (código)                         | `cd`            |
| `pk`                | Indica que é **Primary Key** na tabela de origem | `pk`            |
| `fk`                | Indica que é **Foreign Key** na tabela atual     | `fk`            |

---

#### 💡 Exemplo aplicado na coluna prd_lin_cd_pk_fk da tabela tb_prd:

**Interpretação:**

| Parte | Descrição |
| ------ | ---------- |
| `prd` | Tabela atual (**produtos**) |
| `lin` | Tabela de origem (**linhas_produto**) |
| `cd`  | Campo de origem (**código**) |
| `pk + fk` | Indica que o campo é **Primary Key** na tabela de origem e **Foreign Key** na tabela atual |
