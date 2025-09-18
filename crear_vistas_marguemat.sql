CREATE VIEW VistaReservasClientes AS
SELECT r.ID_Reserva, c.Nombre AS Cliente, c.Apellido, cr.Nombre AS Crucero, r.Fecha_Reserva
FROM Reservas r
JOIN Clientes c ON r.ID_Cliente = c.ID_Cliente
JOIN Cruceros cr ON r.ID_Crucero = cr.ID_Crucero;

CREATE VIEW VistaItinerariosCruceros AS
SELECT it.ID_Itinerario, it.Destino, it.Fecha_Salida, it.Fecha_Llegada, cr.Nombre AS Crucero
FROM Itinerarios it
JOIN Cruceros cr ON it.ID_Crucero = cr.ID_Crucero;