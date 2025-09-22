# 📊 Sistema de Gestión de Inventario

## 🎯 Descripción del Proyecto

Sistema de gestión de inventario desarrollado como evaluación del módulo, que utiliza una base de datos relacional para almacenar y consultar información sobre productos, proveedores y transacciones.

---

## 🏗️ Arquitectura de la Base de Datos

### Modelo Entidad-Relación (ERD)

La base de datos fue diseñada utilizando **ERD Editor** y consta de 3 entidades principales:

#### 📦 Entidades

1. **Productos**
   - `ID_producto` (PK)
   - `nombre_producto`
   - `descripcion_producto`
   - `precio_producto`
   - `cantidad_inventario_producto`

2. **Proveedores**
   - `ID_proveedor` (PK)
   - `nombre_proveedor`
   - `direccion_proveedor`
   - `telefono_proveedor`
   - `email_proveedor`

3. **Transacciones**
   - `ID_transaccion` (PK)
   - `tipo_transaccion` (compra/venta)
   - `fecha_transaccion`
   - `cantidad_transaccion`
   - `ID_producto` (FK)
   - `ID_proveedor` (FK)

#### 🔗 Relaciones

- **Productos** ↔ **Transacciones**: Un producto puede tener muchas transacciones (1:N)
- **Proveedores** ↔ **Transacciones**: Un proveedor puede realizar muchas transacciones (1:N)

---

## 📋 Normalización

### ✅ Tercera Forma Normal (3NF)

El modelo cumple con las tres formas normales:

- **1NF**: Cada celda contiene un valor atómico
- **2NF**: No hay dependencias parciales de la clave primaria
- **3NF**: No hay dependencias transitivas entre atributos no clave

### 🚀 Consideraciones de Desnormalización

Para mejorar el rendimiento en consultas frecuentes, se podría considerar:
- Agregar `nombre_proveedor` en la tabla `Transacciones` para evitar JOINs repetitivos
- Crear una vista materializada con información consolidada

---

## 🛡️ Restricciones e Integridad

### Restricciones Implementadas

- **Precios positivos**: `precio_producto > 0`
- **Inventario no negativo**: `cantidad_inventario_producto >= 0`
- **Cantidades válidas**: `cantidad_transaccion > 0`
- **Tipos de transacción**: Solo 'compra' o 'venta'
- **Fechas válidas**: No pueden ser futuras
- **Integridad referencial**: Claves foráneas con restricciones CASCADE

---

## 📝 Funcionalidades Implementadas

### ✨ Consultas Básicas
- Listado de productos en inventario
- Búsqueda de proveedores por producto
- Transacciones por fecha
- Agregaciones (COUNT, SUM)

### 🔄 Manipulación de Datos (DML)
- Inserción de productos, proveedores y transacciones
- Actualización automática de inventario
- Eliminación con integridad referencial

### 🏦 Transacciones SQL
- Operaciones atómicas con BEGIN TRANSACTION
- Control con COMMIT y ROLLBACK
- Manejo de AUTOCOMMIT

### 🎯 Consultas Complejas
- JOINs (INNER, LEFT) entre múltiples tablas
- Subconsultas para análisis avanzados
- Reportes de ventas por período

---

## 🛠️ Tecnologías Utilizadas

- **Base de Datos**: MySQL
- **Diseño**: ERD Editor
- **Normalización**: Hasta 3NF
- **Integridad**: Claves foráneas y restricciones CHECK
- **Documentación**: GitHub Copilot Claude Sonnet 4

---

## 📁 Estructura de Archivos

```
M5_modulo/
├── modelo.erd          # Modelo ERD (ERD Editor)
├── transaccion.sql     # Scripts SQL completos
├── instrucciones.md    # Especificaciones del proyecto
├── resumensql.md       # Resumen de comandos SQL
└── README.md          # Este archivo
```

---

## 🚀 Instalación y Uso

1. **Crear la base de datos**:
   ```sql
   CREATE DATABASE inventario_db;
   USE inventario_db;
   ```

2. **Ejecutar scripts**:
   ```bash
   mysql -u usuario -p inventario_db < transaccion.sql
   ```

3. **Verificar instalación**:
   ```sql
   SHOW TABLES;
   SELECT COUNT(*) FROM Productos;
   ```

---

## 🎓 Hecho para Programa Especial “Talento Digital Para Chile”, Becas Laborales 2025  - Desarrollo de Aplicaciones Web Full Stack Python Trainee

Módulo 5: Fundamentos de bases de datos relacionales

## 👨‍💻 Autor

Felipe Burgos - [GitHub](https://github.com/Gthrice)