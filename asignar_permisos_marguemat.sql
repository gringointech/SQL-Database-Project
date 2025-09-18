-- Asignar permisos al usuario admin
GRANT ALL PRIVILEGES ON CrucerosDB.* TO 'admin'@'localhost';  -- Admin tiene todos los privilegios

-- Asignar permisos al usuario operador
GRANT SELECT, INSERT ON CrucerosDB.Reservas TO 'operador'@'localhost';  -- Operador puede seleccionar e insertar en la tabla Reservas

-- Asignar permisos al usuario consulta
GRANT SELECT ON CrucerosDB.VistaReservasClientes TO 'consulta'@'localhost';  -- Consulta puede solo seleccionar de la vista
