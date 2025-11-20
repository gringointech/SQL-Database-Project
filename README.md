# Proyecto de Base de Datos - CrucerosDB

Este repositorio contiene una serie de scripts SQL para la gestión de la base de datos **CrucerosDB**, una base de datos para gestionar información sobre cruceros, clientes, reservas e itinerarios. Los scripts están organizados en diferentes categorías para facilitar su comprensión y uso.

## Estructura del Proyecto

### 1. **Creación de la Base de Datos y Tablas**
Estos scripts permiten crear la base de datos y las tablas necesarias para gestionar información relacionada con cruceros, clientes, reservas e itinerarios.

#### `00_proyecto_BD_marguemat.sql`
- **Acción**: Elimina la base de datos si existe, crea una nueva base de datos llamada **CrucerosDB** y las tablas **Cruceros**, **Clientes**, **Reservas**, y **Itinerarios**. 
- **Descripción**: Este script es el principal para la creación de la base de datos y su estructura inicial. Además, inserta datos de ejemplo en las tablas.

#### `creacion_ddbb_tablas_marguemat.sql`
- **Acción**: Elimina la base de datos **CrucerosDB** si ya existe, luego crea la base de datos y las tablas **Cruceros**, **Clientes**, **Reservas**, y **Itinerarios**.
- **Descripción**: Similar al script anterior, pero con un pequeño ajuste en la tabla **Reservas** que ahora también incluye una columna de **ID_Itinerario**.

---

### 2. **Creación de Usuarios y Roles**
Este conjunto de scripts se utiliza para crear usuarios en la base de datos y asignarles roles y permisos adecuados.

#### `crear_usuarios_roles_marguemat.sql`
- **Acción**: Crea tres usuarios de base de datos con diferentes niveles de permisos:
  - **admin**: Acceso completo a la base de datos.
  - **operador**: Permisos para insertar y seleccionar datos en la tabla **Reservas**.
  - **consulta**: Permiso solo para seleccionar datos desde las vistas.

#### `crear_vistas_marguemat.sql`
- **Acción**: Crea dos vistas:
  - **VistaReservasClientes**: Proporciona una vista consolidada de las reservas junto con los datos del cliente y el crucero.
  - **VistaItinerariosCruceros**: Proporciona una vista consolidada de los itinerarios junto con los datos del crucero.

#### `asignar_permisos_marguemat.sql`
- **Acción**: Asigna los permisos correspondientes a cada usuario:
  - **admin**: Todos los privilegios.
  - **operador**: Permisos para insertar y seleccionar en la tabla **Reservas**.
  - **consulta**: Permiso solo para seleccionar desde la vista **VistaReservasClientes**.

#### `revocación_permisos_marguemat.sql`
- **Acción**: Revoca todos los privilegios de los usuarios **operador** y **consulta** en la base de datos **CrucerosDB**.

---

### 3. **Gestión de Índices**
Estos scripts crean y eliminan índices para mejorar el rendimiento de las consultas en las tablas.

#### `indices_marguemat.sql`
- **Acción**: Crea dos índices:
  - **idx_destino_itinerarios**: En la columna **Destino** de la tabla **Itinerarios**.
  - **idx_ano_fabricacion**: En la columna **Año_Fabricacion** de la tabla **Cruceros**.

#### `eliminar_indices_marguemat.sql`
- **Acción**: Elimina los índices **idx_destino_itinerarios** en la tabla **Itinerarios** y **idx_ano_fabricacion** en la tabla **Cruceros**.

---

### 4. **Población de Datos**
Este conjunto de scripts se utiliza para insertar datos de ejemplo en las tablas, lo que permite probar la funcionalidad de la base de datos.

#### `inserts_poblacion_marguemat.sql`
- **Acción**: Inserta datos de ejemplo en las tablas **Cruceros**, **Clientes**, **Reservas**, e **Itinerarios**. 
  - Datos de cruceros como **Mar Azul**, **Sol del Caribe**, y otros.
  - Datos de clientes como **Carlos Pérez**, **Ana Gómez**, entre otros.
  - Datos de reservas y itinerarios asociados.

---

### 5. **Eliminación de la Base de Datos y Objetos**
Estos scripts se utilizan para eliminar objetos de la base de datos, como tablas, vistas y la propia base de datos.

#### `eliminacion_bbdd_marguemat.sql`
- **Acción**: Elimina la base de datos **CrucerosDB** si existe.

#### `eliminar_usuarios_marguemat.sql`
- **Acción**: Elimina los usuarios **admin**, **operador** y **consulta** de la base de datos.

#### `eliminar_vistas_marguemat.sql`
- **Acción**: Elimina las vistas **VistaReservasClientes** y **VistaItinerariosCruceros**.

---

## Requisitos
- **MySQL** o **MariaDB** instalado en tu sistema.
- Un usuario con privilegios de **administrador** o **root** para ejecutar los scripts que afectan la base de datos, como la creación de usuarios, asignación de permisos, etc.
  
## Instrucciones de Uso

1. **Clonar o descargar** este repositorio en tu máquina.
2. Abre tu cliente de **MySQL** o **MariaDB** e ingresa con privilegios de **root** o un usuario con permisos de administrador.
3. Ejecuta los scripts en el siguiente orden para configurar la base de datos:
   - **Creación de la base de datos y tablas**:
     ```sql
     source 00_proyecto_BD_marguemat.sql;
     ```
   - **Creación de usuarios y roles**:
     ```sql
     source crear_usuarios_roles_marguemat.sql;
     ```
   - **Creación de vistas**:
     ```sql
     source crear_vistas_marguemat.sql;
     ```
   - **Asignación de permisos**:
     ```sql
     source asignar_permisos_marguemat.sql;
     ```
   - **Población de datos**:
     ```sql
     source inserts_poblacion_marguemat.sql;
     ```
4. Si deseas realizar alguna **eliminación** (de base de datos, usuarios, vistas, etc.), puedes ejecutar los scripts correspondientes:
   - **Eliminar la base de datos**:
     ```sql
     source eliminacion_bbdd_marguemat.sql;
     ```
   - **Eliminar los usuarios**:
     ```sql
     source eliminar_usuarios_marguemat.sql;
     ```

5. **Revocar permisos** (si es necesario):
   ```sql
   source revocación_permisos_marguemat.sql;

## Notas Adicionales

**Población de Datos**: Los scripts de población de datos incluyen información ficticia para propósitos de prueba. Asegúrate de ajustar los datos según las necesidades de tu entorno de producción.

**Copia de Seguridad**: Es recomendable realizar una copia de seguridad de tu base de datos antes de ejecutar cualquier script que realice cambios importantes, como la eliminación de usuarios o la base de datos.

**Índices**: Los índices ayudan a mejorar el rendimiento de las consultas, pero deben usarse con precaución, ya que también pueden afectar el rendimiento de las inserciones y actualizaciones. Evalúa si realmente necesitas los índices en las tablas de alto tráfico.

**Revocar Permisos**: La revocación de permisos se puede utilizar para evitar que los usuarios con acceso limitado realicen operaciones no deseadas. Asegúrate de revocar permisos cuando ya no sean necesarios para garantizar la seguridad de la base de datos.
