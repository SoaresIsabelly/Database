CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;



SET FOREIGN_KEY_CHECKS = 0;


DROP DATABASE IF EXISTS hospital_db;
CREATE DATABASE hospital_db;
USE hospital_db;


REATE TABLE `Consulta` (
  `id_consulta` INT PRIMARY KEY,
  `data_hora` DATETIME,
  `id_medico` INT,
  `id_paciente` INT,
  `id_especialidade_buscada` INT,
  `valor_consulta` DECIMAL(10, 2),
  `num_carteira_convenio` VARCHAR(50),
  
  FOREIGN KEY (`id_medico`)
      REFERENCES `Medico`(`id_medico`),
  FOREIGN KEY (`id_paciente`)
      REFERENCES `Paciente`(`id_paciente`), -- CORRIGIDO: Referencia ID do Paciente
  FOREIGN KEY (`id_especialidade_buscada`)
      REFERENCES `Especialidade`(`id_especialidade`)
) ENGINE=INNODB;

-- 8. Tabela Receita_item (FKs para Consulta e Medicamento)
CREATE TABLE `Receita_item` (
  `id_receita_item` INT PRIMARY KEY,
  `id_consulta` INT,
  `id_medicamento` INT,
  `quantidade` INT,
  `instrucoes_uso` TEXT,
  FOREIGN KEY (`id_consulta`)
      REFERENCES `Consulta`(`id_consulta`),
  FOREIGN KEY (`id_medicamento`)
      REFERENCES `Medicamento`(`id_medicamento`)
) ENGINE=INNODB;

-- 9. Tabela Tipo_quarto
CREATE TABLE `Tipo_quarto` (
  `id_tipo` INT PRIMARY KEY,
  `descricao` VARCHAR(100), -- CORRIGIDO: Nome do campo
  `valor_diaria` DECIMAL(10, 2)
) ENGINE=INNODB;

-- 10. Tabela Quarto (FK para Tipo_quarto)
CREATE TABLE `Quarto` (
  `id_quarto` INT PRIMARY KEY,
  `numero` VARCHAR(10),
  `id_tipo` INT,
  FOREIGN KEY (`id_tipo`) -- CORRIGIDO: Referencia o tipo de quarto
      REFERENCES `Tipo_quarto`(`id_tipo`)
) ENGINE=INNODB;

-- 11. Tabela Enfermeiro
CREATE TABLE `Enfermeiro` (
  `id_enfermeiro` INT PRIMARY KEY,
  `nome` VARCHAR(255),
  `cpf` VARCHAR(14) UNIQUE,
  `coren` VARCHAR(15) UNIQUE -- COREN deve ser UNIQUE
) ENGINE=INNODB;

-- 12. Tabela Internacao (FKs para Paciente, Medico, Quarto)
CREATE TABLE `Internacao` (
  `id_internacao` INT PRIMARY KEY,
  `data_entrada` DATETIME,
  `data_prev_alta` DATE,
  `data_alta` DATE,
  `procedimento` TEXT,
  `id_paciente` INT,
  `id_medico` INT,
  `id_quarto` INT,
  
  FOREIGN KEY (`id_paciente`)
      REFERENCES `Paciente`(`id_paciente`),
  FOREIGN KEY (`id_medico`)
      REFERENCES `Medico`(`id_medico`),
  FOREIGN KEY (`id_quarto`)
      REFERENCES `Quarto`(`id_quarto`)
) ENGINE=INNODB;

-- 13. Tabela Internacao_enfermeiro (Ponte N:N)
CREATE TABLE `Internacao_enfermeiro` (
  `id_internacao` INT,
  `id_enfermeiro` INT,
  PRIMARY KEY (`id_internacao`, `id_enfermeiro`),
  FOREIGN KEY (`id_internacao`)
      REFERENCES `Internacao`(`id_internacao`),
  FOREIGN KEY (`id_enfermeiro`)
      REFERENCES `Enfermeiro`(`id_enfermeiro`)
) ENGINE=INNODB;

-- FINAL DO BLOCO DE EXECUÇÃO
SET FOREIGN_KEY_CHECKS = 1;

