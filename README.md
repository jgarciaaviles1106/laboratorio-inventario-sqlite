# Gestión de Inventario Local con Flutter y SQLite

Aplicación móvil desarrollada en **Flutter** y **Dart** que implementa persistencia local mediante **SQLite (`sqflite`)** bajo una arquitectura modular en capas, permitiendo realizar operaciones completas de creación, lectura, actualización y eliminación (CRUD) de productos con validaciones estrictas de integridad y manejo de estados de interfaz.

## Identificación del Estudiante
* **Estudiante:** Julio César García Avilés
* **Carnet:** 29-0402-2022
* **Universidad:** Universidad Tecnológica de El Salvador (UTEC)
* **Asignatura:** ETPS3
* **Repositorio:** `laboratorio-inventario-sqlite`

---

## Características Principales
* **Persistencia Local en SQLite (`inventario.db`):** Creación automática de la tabla `productos` en el primer arranque mediante `DatabaseHelper` (patrón *Singleton*) con restricciones de integridad `NOT NULL` y `CHECK (precio >= 0)` / `CHECK (cantidad >= 0)`.
* **Operaciones CRUD Completas:**
  * **Crear:** Formulario validado para registrar nuevos productos.
  * **Leer:** Listado dinámico ordenado alfabéticamente (`COLLATE NOCASE ASC`) con indicador de carga y estado vacío (`No hay productos registrados`).
  * **Actualizar:** Reutilización del formulario con precarga de datos y actualización parametrizada por `id`.
  * **Eliminar:** Confirmación mediante `AlertDialog` previo al borrado definitivo en base de datos.
* **Validaciones y Retroalimentación:** Validación de nombre obligatorio, precio numérico no negativo, cantidad entera no negativa, control de descripción vacía (`Sin descripción`) y notificaciones mediante `SnackBar`.

---

## Estructura del Proyecto

```text
inventario_sqlite/
├── lib/
│   ├── main.dart                              # Punto de entrada e inicialización de la app
│   ├── models/
│   │   └── producto.dart                      # Modelo Producto (toMap, fromMap, copyWith)
│   ├── database/
│   │   └── database_helper.dart               # Singleton SQLite y operaciones CRUD parametrizadas
│   ├── screens/
│   │   ├── lista_productos_screen.dart        # Pantalla principal, listado, diálogo y SnackBars
│   │   └── formulario_producto_screen.dart    # Formulario único para registrar y editar productos
│   └── widgets/
│       └── producto_card.dart                 # Componente visual reutilizable de tarjeta
├── test/
│   └── widget_test.dart                       # Pruebas automatizadas de carga inicial de interfaz
├── docs/
│   ├── matriz_pruebas.md                      # Matriz detallada de 16 casos de prueba (P01–P16)
│   └── evidencias/                            # Capturas reales de ejecución y pruebas (E1–E8)
└── pubspec.yaml                               # Dependencias (sqflite, path)
## Conclusiones

* **Persistencia Local Confiable con SQLite:** La implementación del patrón *Singleton* en `DatabaseHelper` junto con restricciones de integridad a nivel de esquema (`NOT NULL` y `CHECK`) garantiza que el almacenamiento local en `inventario.db` mantenga consistencia entre sesiones, incluso tras el cierre completo de la aplicación.
* **Separación de Responsabilidades y Mantenibilidad:** Dividir el proyecto en capas independientes (`models`, `database`, `screens` y `widgets`) permitió reutilizar un único formulario para las operaciones de creación y edición, reduciendo duplicidad de código y facilitando el mantenimiento.
* **Validación Preventiva y Calidad de Software:** La combinación de validaciones en interfaz (`Form` y `TextFormField`), consultas parametrizadas (`whereArgs`), verificación mediante 16 casos de prueba funcionales (`P01`–`P16`) y análisis estático limpio (`flutter analyze` y `flutter test`) asegura una experiencia robusta y libre de errores de ejecución.