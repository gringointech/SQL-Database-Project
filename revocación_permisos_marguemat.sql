-- Revocar permisos al usuario operador (ejemplo de revocación)
REVOKE ALL PRIVILEGES ON CrucerosDB.* FROM 'operador'@'localhost';

-- Revocar permisos al usuario consulta (ejemplo de revocación)
REVOKE ALL PRIVILEGES ON CrucerosDB.* FROM 'consulta'@'localhost';
