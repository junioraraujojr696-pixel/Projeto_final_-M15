-- CONSULTAS
 
-- Seleção simples: mostrar todos os clientes

SELECT * FROM Clientes;
 
-- Seleção com condições: destinos com preço acima de 600€

SELECT * FROM Destinos WHERE precoBase > 600;
 
-- Junção: reservas com nome do cliente, destino e hotel

SELECT r.idReserva, c.nome AS Cliente, d.nome AS Destino, h.nome AS Hotel, r.dataReserva

FROM Reservas r

JOIN Clientes c ON r.idCliente = c.idCliente

JOIN Destinos d ON r.idDestino = d.idDestino

JOIN Hoteis h ON r.idHotel = h.idHotel;
 
-- Agregação: número de reservas por destino

SELECT d.nome AS Destino, COUNT(r.idReserva) AS TotalReservas

FROM Destinos d

LEFT JOIN Reservas r ON d.idDestino = r.idDestino

GROUP BY d.nome;
 
-- Agregação: preço médio dos voos

SELECT AVG(precoVoo) AS PrecoMedioVoos FROM Voos;
 
-- Agregação: hotel mais caro por noite

SELECT nome AS HotelMaisCaro, MAX(precoNoite) AS PrecoMaximo FROM Hoteis;
 
-- Atualização: mudar o email de um cliente

UPDATE Clientes SET email = 'bella.novo@mail.com' WHERE idCliente = 1;
 
-- Eliminação: apagar uma reserva e um voo

DELETE FROM Reservas WHERE idReserva = 5;

DELETE FROM Voos WHERE idVoo = 5;