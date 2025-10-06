-- CRIAÇÃO DA BASE DE DADOS E TABELAS

DROP DATABASE IF EXISTS AgenciaViagens;

CREATE DATABASE AgenciaViagens;

USE AgenciaViagens;
 
-- Tabela Clientes

CREATE TABLE Clientes (

    idCliente INT AUTO_INCREMENT PRIMARY KEY,

    nome VARCHAR(100) NOT NULL,

    nif VARCHAR(9) UNIQUE NOT NULL,

    email VARCHAR(100),

    telefone VARCHAR(15),

    morada VARCHAR(200)

);
 
-- Tabela Destinos

CREATE TABLE Destinos (

    idDestino INT AUTO_INCREMENT PRIMARY KEY,

    nome VARCHAR(100) NOT NULL,

    pais VARCHAR(50),

    precoBase DECIMAL(10,2) NOT NULL

);
 
-- Tabela Voos

CREATE TABLE Voos (

    idVoo INT AUTO_INCREMENT PRIMARY KEY,

    companhia VARCHAR(100),

    origem VARCHAR(50),

    destino VARCHAR(50),

    dataVoo DATE NOT NULL,

    precoVoo DECIMAL(10,2)

);
 
-- Tabela Hoteis

CREATE TABLE Hoteis (

    idHotel INT AUTO_INCREMENT PRIMARY KEY,

    nome VARCHAR(100) NOT NULL,

    cidade VARCHAR(50),

    estrelas INT,

    precoNoite DECIMAL(10,2)

);
 
-- Tabela Reservas

CREATE TABLE Reservas (

    idReserva INT AUTO_INCREMENT PRIMARY KEY,

    dataReserva DATE NOT NULL,

    idCliente INT NOT NULL,

    idDestino INT NOT NULL,

    idVoo INT,

    idHotel INT,

    FOREIGN KEY (idCliente) REFERENCES Clientes(idCliente),

    FOREIGN KEY (idDestino) REFERENCES Destinos(idDestino),

    FOREIGN KEY (idVoo) REFERENCES Voos(idVoo),

    FOREIGN KEY (idHotel) REFERENCES Hoteis(idHotel)

);