/* Remover tabelas existentes */
-- DROP TABLE IF EXISTS dbnctrlestq.tb_dtl_ped;
-- DROP TABLE IF EXISTS dbnctrlestq.tb_ped;
-- DROP TABLE IF EXISTS dbnctrlestq.tb_pag;
-- DROP TABLE IF EXISTS dbnctrlestq.tb_cli;
-- DROP TABLE IF EXISTS dbnctrlestq.tb_fun;
-- DROP TABLE IF EXISTS dbnctrlestq.tb_esc;
-- DROP TABLE IF EXISTS dbnctrlestq.tb_prd;
-- DROP TABLE IF EXISTS dbnctrlestq.tb_lin_prd;

/* Criar as tabelas */

-- Tabela de linhas de produto (categorias) - Acrônimo: lin
CREATE TABLE dbnctrlestq.tb_lin_prd (
  lin_cd_pk VARCHAR(50),
  lin_ds_txt VARCHAR(4000) DEFAULT NULL,
  lin_ds_html MEDIUMTEXT,
  lin_im MEDIUMBLOB,
  PRIMARY KEY (lin_cd_pk)
);

-- Tabela de produtos - Acrônimo: prd
CREATE TABLE dbnctrlestq.tb_prd (
  prd_cd_pk VARCHAR(15),
  prd_nm VARCHAR(70) NOT NULL,
  prd_lin_cd_pk_fk VARCHAR(50) NOT NULL,
  prd_sc VARCHAR(10) NOT NULL,
  prd_for VARCHAR(50) NOT NULL,
  prd_ds TEXT NOT NULL,
  prd_qt_est SMALLINT(6) NOT NULL,
  prd_vl_comp DECIMAL(10,2) NOT NULL,
  prd_vl_vend DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (prd_cd_pk),
  FOREIGN KEY (prd_lin_cd_pk_fk) REFERENCES dbnctrlestq.tb_lin_prd (lin_cd_pk)
);

-- Tabela de escritórios/filiais - Acrônimo: esc
CREATE TABLE dbnctrlestq.tb_esc (
  esc_cd_pk VARCHAR(10),
  esc_cid VARCHAR(50) NOT NULL,
  esc_tel VARCHAR(50) NOT NULL,
  esc_end_ln1 VARCHAR(50) NOT NULL,
  esc_end_ln2 VARCHAR(50) DEFAULT NULL,
  esc_est VARCHAR(50) DEFAULT NULL,
  esc_pais VARCHAR(50) NOT NULL,
  esc_cep VARCHAR(15) NOT NULL,
  esc_ter VARCHAR(10) NOT NULL,
  PRIMARY KEY (esc_cd_pk)
);

-- Tabela de funcionários/empregados - Acrônimo: fun
CREATE TABLE dbnctrlestq.tb_fun (
  fun_cd_pk INT,
  fun_nm_sob VARCHAR(50) NOT NULL,
  fun_nm VARCHAR(50) NOT NULL,
  fun_ext VARCHAR(10) NOT NULL,
  fun_eml VARCHAR(100) NOT NULL,
  fun_esc_cd_pk_fk VARCHAR(10) NOT NULL,
  fun_fun_cd_pk_fk INT DEFAULT NULL,
  fun_crg VARCHAR(50) NOT NULL,
  PRIMARY KEY (fun_cd_pk),
  FOREIGN KEY (fun_esc_cd_pk_fk) REFERENCES dbnctrlestq.tb_esc (esc_cd_pk),
  FOREIGN KEY (fun_fun_cd_pk_fk) REFERENCES dbnctrlestq.tb_fun (fun_cd_pk)
);

-- Tabela de clientes - Acrônimo: cli
CREATE TABLE dbnctrlestq.tb_cli (
  cli_cd_pk INT,
  cli_nm VARCHAR(50) NOT NULL,
  cli_nm_sob_ctt VARCHAR(50) NOT NULL,
  cli_nm_ctt VARCHAR(50) NOT NULL,
  cli_tel VARCHAR(50) NOT NULL,
  cli_end_ln1 VARCHAR(50) NOT NULL,
  cli_end_ln2 VARCHAR(50) DEFAULT NULL,
  cli_cid VARCHAR(50) NOT NULL,
  cli_est VARCHAR(50) DEFAULT NULL,
  cli_cep VARCHAR(15) DEFAULT NULL,
  cli_pais VARCHAR(50) NOT NULL,
  cli_fun_cd_pk_fk INT DEFAULT NULL,
  cli_vl_lim_cred DECIMAL(10,2) DEFAULT NULL,
  PRIMARY KEY (cli_cd_pk),
  FOREIGN KEY (cli_fun_cd_pk_fk) REFERENCES dbnctrlestq.tb_fun (fun_cd_pk)
);

-- Tabela de pagamentos - Acrônimo: pag
CREATE TABLE dbnctrlestq.tb_pag (
  pag_cli_cd_pk_fk INT,
  pag_nr_chq VARCHAR(50) NOT NULL,
  pag_dt DATE NOT NULL,
  pag_vl DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (pag_cli_cd_pk_fk, pag_nr_chq),
  FOREIGN KEY (pag_cli_cd_pk_fk) REFERENCES dbnctrlestq.tb_cli (cli_cd_pk)
);

-- Tabela de pedidos - Acrônimo: ped
CREATE TABLE dbnctrlestq.tb_ped (
  ped_cd_pk INT,
  ped_dt DATE NOT NULL,
  ped_dt_req DATE NOT NULL,
  ped_dt_env DATE DEFAULT NULL,
  ped_st VARCHAR(15) NOT NULL,
  ped_coment TEXT,
  ped_cli_cd_pk_fk INT NOT NULL,
  PRIMARY KEY (ped_cd_pk),
  FOREIGN KEY (ped_cli_cd_pk_fk) REFERENCES dbnctrlestq.tb_cli (cli_cd_pk)
);

-- Tabela de detalhes dos pedidos - Acrônimo: dtl
CREATE TABLE dbnctrlestq.tb_dtl_ped (
  dtl_ped_cd_pk_fk INT,
  dtl_prd_cd_pk_fk VARCHAR(15) NOT NULL,
  dtl_qt_ped INT NOT NULL,
  dtl_vl_und DECIMAL(10,2) NOT NULL,
  dtl_nr_lin SMALLINT(6) NOT NULL,
  PRIMARY KEY (dtl_ped_cd_pk_fk, dtl_prd_cd_pk_fk),
  FOREIGN KEY (dtl_ped_cd_pk_fk) REFERENCES dbnctrlestq.tb_ped (ped_cd_pk),
  FOREIGN KEY (dtl_prd_cd_pk_fk) REFERENCES dbnctrlestq.tb_prd (prd_cd_pk)
);