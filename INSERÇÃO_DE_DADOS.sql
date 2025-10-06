-- INSERÇÃO DE DADOS

INSERT INTO Clientes (nome, nif, email, telefone, morada) VALUES

('Bella Santos', '123456789', 'bella.santos@mail.com', '939454982', 'Lisboa'),

('Christian Mabuza', '987654321', 'christian.mabuza@mail.com', '938765432', 'Luanda'),

('Luís Araújo', '111222333', 'luis.araujo@mail.com', '937112233', 'Maputo'),

('Armando Almeida', '444555666', 'armando.almeida@mail.com', '936445566', 'Praia'),

('Lucas Araújo', '777888999', 'lucas.araujo@mail.com', '935778899', 'Nova Iorque');
 
INSERT INTO Destinos (nome, pais, precoBase) VALUES

('Lisboa', 'Portugal', 500.00),

('Luanda', 'Angola', 650.00),

('Maputo', 'Moçambique', 700.00),

('Praia', 'Cabo Verde', 550.00),

('Nova Iorque', 'Estados Unidos', 1200.00);
 
INSERT INTO Voos (companhia, origem, destino, dataVoo, precoVoo) VALUES

('TAP', 'Luanda', 'Lisboa', '2025-06-10', 200.00),

('TAAG', 'Lisboa', 'Luanda', '2025-07-05', 400.00),

('LAM', 'Lisboa', 'Maputo', '2025-08-20', 500.00),

('Cabo Verde Airlines', 'Lisboa', 'Praia', '2025-09-15', 350.00),

('United Airlines', 'Lisboa', 'Nova Iorque', '2025-10-12', 800.00);
 
INSERT INTO Hoteis (nome, cidade, estrelas, precoNoite) VALUES

('Hotel Lisboa Lux', 'Lisboa', 4, 120.00),

('Luanda Palace', 'Luanda', 5, 180.00),

('Maputo Stay', 'Maputo', 4, 150.00),

('Praia Sun', 'Praia', 3, 100.00),

('NYC Central', 'Nova Iorque', 5, 250.00);
 
INSERT INTO Reservas (dataReserva, idCliente, idDestino, idVoo, idHotel) VALUES

('2025-05-01', 1, 1, 1, 1),

('2025-05-02', 2, 2, 2, 2),

('2025-05-03', 3, 3, 3, 3),

('2025-05-04', 4, 4, 4, 4),

('2025-05-05', 5, 5, 5, 5);