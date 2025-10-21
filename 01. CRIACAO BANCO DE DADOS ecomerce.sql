/*CRIANDO O BANCO DE DADOS*/
CREATE DATABASE ecomerce;

/*ACESSANDO O BANCO DE DADOS*/
USE ecomerce;

/*TABELAS DO BANCO DE DADOS*/

CREATE TABLE 
Clientes(
id int auto_increment primary key,
nome varchar(100) not null,
email varchar(100),
senha varchar(10) not null,
telefone varchar(20),
criado_em datetime default current_timestamp
);

CREATE TABLE Enderecos(
id int auto_increment primary key,
cliente_id int,
rua varchar(100),
numero varchar(100),
complemento varchar(100),
bairro varchar(50),
cidade varchar(50),
estado char(2)
);

CREATE TABLE Categorias(
id int auto_increment primary key,
nome varchar(100) not null,
descricao text
);

CREATE TABLE Produtos(
id int auto_increment primary key,
cliente_id int,
data_pedido datetime default current_timestamp,
status varchar(50) default 'pendente',
total decimal(10,2)
);

CREATE TABLE Itens_Pedidos(
id int auto_increment primary key,
pedido_id int,
produto_id int,
quantidade int not null,
preco_unitario decimal(10,2) not null
);

/*RENOMEANDO UMA COLUNA*/
ALTER TABLE Clientes
change column telefone celular varchar(15);
/*RENOMEANDO TABELA*/
RENAME TABLE Clientes to usuarios;
/*ALTERANDO TIPO DE DADOS DE UMA COLUNA*/
ALTER TABLE usuarios
add column telefone varchar(12) after email;
