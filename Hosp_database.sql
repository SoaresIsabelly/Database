CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;



SET FOREIGN_KEY_CHECKS = 0;


DROP DATABASE IF EXISTS hospital_db;
CREATE DATABASE hospital_db;
USE hospital_db;


CREATE TABLE `Medico` (
  `id_medico` INT PRIMARY KEY,                       
  `nome` VARCHAR(255),
  `tipo_crm` VARCHAR(50), 
  `registro_pessoal` VARCHAR(50)
) ENGINE=INNODB;


CREATE TABLE `Especialidade` (
  `id_especialidade` INT PRIMARY KEY,
  `nome_especialidade` VARCHAR(100)
) ENGINE=INNODB;


CREATE TABLE `Convenio` (
  `id_convenio` INT PRIMARY KEY,
  `nome` VARCHAR(100),
  `cnpj` VARCHAR(18),
  `tempo_carencia_dias` INT
) ENGINE=INNODB;


CREATE TABLE `Paciente` (
  `id_paciente` INT PRIMARY KEY,
  `nome` VARCHAR(255),
  `data_nascimento` DATE,
  `endereco` VARCHAR(255),
  `telefone` VARCHAR(15),
  `email` VARCHAR(100),
  `cpf` VARCHAR(14) UNIQUE, 
  `rg` VARCHAR(20),
  `id_convenio` INT,
  
  
  FOREIGN KEY (`id_convenio`)
      REFERENCES `Convenio`(`id_convenio`)
) ENGINE=INNODB;


CREATE TABLE `Med_Especialidade` (
  `id_medico` INT,
  `id_especialidade` INT,
  PRIMARY KEY (`id_medico`, `id_especialidade`), 
  
  
  FOREIGN KEY (`id_medico`)
      REFERENCES `Medico`(`id_medico`),
  FOREIGN KEY (`id_especialidade`)
      REFERENCES `Especialidade`(`id_especialidade`)
) ENGINE=INNODB;


CREATE TABLE `Medicamento` (
  `id_medicamento` INT PRIMARY KEY,
  `nome_medicamento` VARCHAR(150)
) ENGINE=INNODB;

-- Tabela Consulta (PK, FKs para Médico, Paciente, Especialidade)
CREATE TABLE `Consulta` (
  `id_consulta` INT PRIMARY KEY,
  `data_hora` DATETIME,
  `id_medico` INT,
  `id_paciente` INT,
  `id_especialidade_buscada` INT,
  `valor_consulta` DECIMAL(10, 2),
  `num_carteira_convenio` VARCHAR(50),
  
  -- FK CORRIGIDA: Referencia id_medico na tabela Medico (não o Nome)
  FOREIGN KEY (`id_medico`)
      REFERENCES `Medico`(`id_medico`),
      
  -- FK CORRIGIDA: Referencia id_paciente na tabela Paciente
  FOREIGN KEY (`id_paciente`)
      REFERENCES `Paciente`(`id_paciente`),
      
  -- FK Adicional para a Especialidade Buscada
  FOREIGN KEY (`id_especialidade_buscada`)
      REFERENCES `Especialidade`(`id_especialidade`)
) ENGINE=INNODB;

-- Tabela Receita_item (PK, FKs para Consulta e Medicamento)
CREATE TABLE `Receita_item` (
  `id_receita_item` INT PRIMARY KEY,
  `id_consulta` INT,
  `id_medicamento` INT,
  `quantidade` INT,
  `instrucoes_uso` TEXT,
  
  -- FK CORRIGIDA: Liga à tabela Consulta pela chave primária (id_consulta)
  FOREIGN KEY (`id_consulta`)
      REFERENCES `Consulta`(`id_consulta`),
      
  -- FK CORRIGIDA: Liga à tabela Medicamento pela chave primária (id_medicamento)
  FOREIGN KEY (`id_medicamento`)
      REFERENCES `Medicamento`(`id_medicamento`)
) ENGINE=INNODB;

-- 4. ATIVA A VERIFICAÇÃO DE CHAVES ESTRANGEIRAS NOVAMENTE
SET FOREIGN_KEY_CHECKS = 1;