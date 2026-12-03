# Matriz de Pruebas Funcionales y Técnicas

## Datos de Identificación
* **Estudiante:** Julio César García Avilés
* **Carnet:** 29-0402-2022
* **Institución:** Universidad Tecnológica de El Salvador (UTEC)
* **Asignatura:** ETPS3
* **Proyecto:** Aplicación Móvil de Gestión de Inventario con SQLite (`laboratorio-inventario-sqlite`)
* **Entorno de Prueba:** Emulador Android (Pixel 3a XL API 30) / Flutter & SQLite (`sqflite`)
* **Fecha de Ejecución:** 2 de diciembre de 2026

---

## Resumen de Resultados

| Total de Casos | Aprobados | Fallidos | Cobertura |
| :---: | :---: | :---: | :---: |
| **16** | **16** | **0** | **100%** |

---

## Matriz Detallada de Casos de Prueba (P01 – P16)

| ID | Caso de Prueba | Precondición | Pasos de Ejecución | Resultado Esperado | Resultado Obtenido | Estado | Evidencia |
| :--- | :--- | :--- | :--- | :--- | :--- | :---: | :---: |
| **P01** | Arranque inicial con base de datos vacía | Aplicación recién instalada o sin registros en `inventario.db`. | 1. Abrir la aplicación.<br>2. Observar la pantalla principal `Inventario`. | Se muestra el título `Inventario`, el mensaje `No hay productos registrados` y el botón flotante `+`. | Se creó `inventario.db` automáticamente y se visualizó el mensaje de lista vacía y el botón `+`. | Aprobado | [E1.png](evidencias/E1.png) |
| **P02** | Registro de producto válido | Pantalla principal abierta. | 1. Pulsar `+`.<br>2. Ingresar `Cuaderno`, `Rayado de 100 hojas`, `3.50`, `25`.<br>3. Pulsar `Guardar`. | El producto se inserta en SQLite, regresa al listado, se muestra en pantalla y aparece el `SnackBar` `"Producto guardado"`. | Registro almacenado correctamente; se visualizó el `SnackBar` `"Producto guardado"` y la tarjeta en lista. | Aprobado | [E2.png](evidencias/E2.png) |
| **P03** | Registro de múltiples productos y orden alfabético | Al menos un producto registrado. | 1. Registrar `Lápiz` (`0.75`, `50`), `Borrador` (`0.50`, `40`) y `Regla` (`1.25`, `15`).<br>2. Verificar el listado. | Todos los productos se muestran ordenados alfabéticamente (`Borrador`, `Cuaderno`, `Lápiz`, `Regla`). | Se listaron los 4 registros ordenados alfabéticamente sin importar mayúsculas/minúsculas. | Aprobado | [E3.png](evidencias/E3.png) |
| **P04** | Edición de producto existente | Listado con productos registrados (`Cuaderno`). | 1. Pulsar el ícono de editar en `Cuaderno`.<br>2. Cambiar precio a `4.00` y cantidad a `30`.<br>3. Pulsar `Actualizar`. | Los datos se cargan previamente, se actualizan en SQLite y se muestra `"Producto actualizado"`. | Formulario precargado correctamente; tarjeta actualizada a `$4.00` y `30` unidades con confirmación visual. | Aprobado | [E4.png](evidencias/E4.png) |
| **P05** | Integridad de actualización por ID único | Múltiples productos en la base de datos. | 1. Editar `Cuaderno`.<br>2. Verificar los demás productos (`Borrador`, `Lápiz`, `Regla`). | Únicamente se modifica el registro seleccionado mediante `where: 'id = ?'`, dejando intactos los demás. | Solo `Cuaderno` cambió sus valores; el resto del inventario permaneció sin alteraciones. | Aprobado | [E4.png](evidencias/E4.png) |
| **P06** | Cancelación de eliminación de producto | Listado con productos registrados (`Regla`). | 1. Pulsar el ícono eliminar en `Regla`.<br>2. En el diálogo `Confirmar eliminación`, pulsar `Cancelar`. | El diálogo se cierra y el producto permanece sin cambios en el listado y en SQLite. | Al pulsar `Cancelar`, el diálogo se cerró y `Regla` continuó visible en la lista. | Aprobado | [E5.png](evidencias/E5.png) |
| **P07** | Confirmación de eliminación de producto | Listado con productos registrados (`Regla`). | 1. Pulsar el ícono eliminar en `Regla`.<br>2. Pulsar `Eliminar` en el diálogo de confirmación. | El registro se elimina de SQLite, desaparece del listado y se muestra `"Producto eliminado"`. | `Regla` fue eliminada de `inventario.db`, desapareció de la lista y apareció `"Producto eliminado"`. | Aprobado | [E5.png](evidencias/E5.png) |
| **P08** | Validación de campo `nombre` obligatorio | Formulario de registro/edición abierto. | 1. Dejar vacío el campo `Nombre` (o solo espacios).<br>2. Pulsar `Guardar`. | Se bloquea el envío y se muestra el error `"El nombre es obligatorio."`. | Formulario detenido con mensaje exacto `"El nombre es obligatorio."` sin insertar en SQLite. | Aprobado | [E6.png](evidencias/E6.png) |
| **P09** | Validación de `precio` no numérico o vacío | Formulario abierto. | 1. Dejar `Precio` vacío o ingresar texto no numérico.<br>2. Pulsar `Guardar`. | Se bloquea el envío y se muestra `"Ingrese un precio numérico."`. | Validación activada correctamente mostrando `"Ingrese un precio numérico."`. | Aprobado | [E6.png](evidencias/E6.png) |
| **P10** | Validación de `precio` negativo | Formulario abierto. | 1. Ingresar `-1` en `Precio`.<br>2. Pulsar `Guardar`. | Se bloquea el envío y se muestra `"El precio no puede ser negativo."`. | Validación activada correctamente mostrando `"El precio no puede ser negativo."`. | Aprobado | [E6.png](evidencias/E6.png) |
| **P11** | Validación de `cantidad` entera no negativa | Formulario abierto. | 1. Ingresar `2.5` o `-3` en `Cantidad`.<br>2. Pulsar `Guardar`. | Se bloquea el envío y se muestra `"Ingrese una cantidad entera válida."` o `"La cantidad no puede ser negativa."`. | Rechazó decimales con `"Ingrese una cantidad entera válida."` y negativos con `"La cantidad no puede ser negativa."`. | Aprobado | [E6.png](evidencias/E6.png) |
| **P12** | Producto con `descripción` vacía | Formulario de registro abierto. | 1. Registrar `Borrador` dejando `Descripción` vacía (`0.50`, `40`).<br>2. Guardar y revisar tarjeta. | Se permite guardar y en la tarjeta se visualiza `"Sin descripción"`. | Producto guardado exitosamente y tarjeta renderizada con el texto `"Sin descripción"`. | Aprobado | [E3.png](evidencias/E3.png) |
| **P13** | Persistencia tras cierre completo de la app | Productos guardados previamente en SQLite. | 1. Cerrar completamente la app desde recientes de Android.<br>2. Volver a abrir la aplicación. | Todos los productos guardados y editados permanecen intactos en `inventario.db`. | Al reabrir la app, `Borrador`, `Cuaderno` y `Lápiz` cargaron intactos desde SQLite. | Aprobado | [E7.png](evidencias/E7.png) |
| **P14** | Persistencia tras eliminación y reinicio | Haber eliminado un producto (`Regla`) previamente. | 1. Cerrar completamente la app.<br>2. Volver a abrirla y revisar el listado. | El producto eliminado no vuelve a aparecer tras reiniciar la aplicación. | `Regla` permaneció eliminada tras cerrar y reiniciar la aplicación. | Aprobado | [E7.png](evidencias/E7.png) |
| **P15** | Análisis estático del código fuente | Código fuente completo en `lib/` y `test/`. | 1. Ejecutar `flutter analyze` en la terminal. | El analizador finaliza sin errores ni advertencias (`No issues found!`). | `flutter analyze` finalizó con `No issues found!`. | Aprobado | [E8.png](evidencias/E8.png) |
| **P16** | Ejecución de pruebas automatizadas de widgets | Archivo `test/widget_test.dart` configurado. | 1. Ejecutar `flutter test` en la terminal. | Todas las pruebas pasan sin errores (`All tests passed!`). | `flutter test` ejecutado con éxito (`All tests passed!`). | Aprobado | [E8.png](evidencias/E8.png) |