---
title: Orden de Trabajo (Forma)
category: Documentation
star: 9
sticky: 9
article: false
---

# Orden de Trabajo (Forma)

## Descripción

La forma **Orden de Trabajo (Forma)** es la interfaz ágil para gestionar de manera operativa los proyectos y campañas. Presenta las órdenes de trabajo como tarjetas con su situación financiera y permite crear fases, cargar líneas y generar compras sin entrar al registro completo del proyecto.

Muestra la misma información que la ventana [Orden de Trabajo](./work-order) y que la ventana *Orden de Trabajo y Tareas*; es simplemente otra forma de visualizarla, pensada para trabajos de mayor tamaño que requieren seguimiento de fases, necesidades, costos y rentabilidad en un solo lugar.

## ¿Cuándo se utiliza?

Se utiliza cuando se necesita:

- Consultar rápidamente la situación de las órdenes de trabajo (planificado, comprometido, facturado y margen).
- Crear fases y líneas de un proyecto o campaña directamente desde la vista previa.
- Definir las necesidades del cliente con su costo estimado y su margen.
- Asignar proveedores a cada línea y generar las órdenes de compra correspondientes.
- Analizar la rentabilidad completa de la orden de trabajo.

## Acceso

Menú: Manejo de Proyecto → Asunto → Orden de Trabajo (Forma)

## Pantallas

### Listado de órdenes de trabajo

Muestra las órdenes en formato de tarjetas. Cada tarjeta incluye:

- **Nombre y categoría**
  Nombre de la orden, categoría del proyecto y socio de negocio asociado.

- **Resumen financiero**
  Importes **Planificado**, **Comprometido**, **Facturado** y **Margen**, junto con una barra de avance y la cantidad de tareas.

- **Ver tareas**
  Despliega las tareas de la orden sin abrirla.

- **Acciones de la tarjeta**
  Abrir la orden de trabajo en la ventana completa, agregar y eliminar.

En la parte superior se encuentran:

- **Buscar por nombre**
  Filtra las tarjetas por el nombre de la orden.

- **Búsqueda avanzada**
  Permite filtrar por campos como **Socio**, eligiendo uno o varios valores y definiendo si la condición **Es** o **Excluye** el valor.

- **Nuevo**
  Crea una nueva orden de trabajo.

### Detalle de la orden de trabajo

Al seleccionar una orden se abre su detalle, con las siguientes secciones:

- **Encabezado**
  Datos generales: socio de negocio, categoría, contrato, lista de precios, moneda, término de pago, agente comercial, indicador **Basado en costo**, aprobación del cliente, fechas y total planificado. También muestra el progreso, la cantidad de solicitudes y el costo.

- **Financiero**
  Tarjetas de **Planificado**, **Comprometido**, **Facturado** y **Balance**, con barras comparativas y el **Margen planificado** (planificado menos costo) expresado en monto y porcentaje.

- **Fases y líneas**
  Estructura de la orden: cada fase agrupa sus líneas con producto, cantidad, costo, margen y precio de venta.

- **Tareas**
  Seguimiento de las tareas de la orden.

- **Distribución**
  Vista de la situación de lo planificado, lo ordenado y lo comprado, con la rentabilidad de la orden.

Desde el detalle están disponibles los botones **Actualizar**, **Editar**, **Imprimir cronograma** y **Procesos**.

## Fases y líneas

### Fases

Una fase agrupa las líneas de una parte del trabajo. Al crear o editar una fase se define:

- **Nombre y Descripción**
  Identifican la fase y, opcionalmente, el detalle de lo solicitado.

- **Tipo de fase**
  Clasifica la fase dentro de la orden.

- **Producto, Cantidad planeada y Precio planeado**
  Si el precio planeado es 0, se toma el precio de la lista de precios.

- **Proveedor (dropship)**
  Proveedor asociado a toda la fase.

- **Categoría de producto**
  Limita el buscador de productos de las líneas de la fase a esa categoría.

### Productos disponibles al crear líneas

El buscador de productos de una línea depende de cómo esté definida la fase:

| Configuración de la fase | Productos que se muestran |
|---|---|
| Con **Proveedor** definido | Solo los productos de ese proveedor, según la configuración de compras del producto |
| Sin proveedor y con **Categoría de producto** | Todos los productos de esa categoría |
| Sin proveedor ni categoría | Sin restricción por proveedor ni categoría |

Para aprovechar la configuración por categoría, los productos deben estar asignados a la categoría correspondiente en la ventana de categorías de producto.

### Líneas

Cada línea representa una necesidad del proyecto. Al crearla se indican:

- **Descripción o detalle**
  Texto libre con lo que solicita el cliente.

- **Producto**
  Producto o tarea de la necesidad. Se puede crear un producto nuevo y agregarlo a la línea directamente.

- **Cantidad**
  Cantidad deseada, expresada en la unidad que corresponda.

- **Costo**
  Costo conocido o estimado (opcional).

- **Margen**
  Porcentaje que se aplica sobre el costo.

Al presionar **Enter**, el sistema crea la línea.

## Cálculo del margen

El margen se calcula **de abajo hacia arriba**: se parte del costo y se agrega el porcentaje de margen para obtener el precio de venta.

```
Precio de venta = Costo + (Costo × Margen %)
```

Ejemplo:

| Costo | Margen | Precio de venta |
|---:|---:|---:|
| 1.000.000 | 10 % | 1.100.000 |
| 1.000.000 | 50 % | 1.500.000 |

El margen puede definirse por línea o por defecto para todo el proyecto. Si no se conoce el costo, puede cargarse solo el margen.

## Proveedores y compra

En cada línea, al marcar el indicador **Comprado**, se habilita el campo **Proveedor**, donde se registra quién abastece esa necesidad. Esto permite ver en una sola pantalla, por línea, el concepto, el precio de venta, el costo, el margen y el proveedor.

Las líneas pendientes de compra se gestionan desde [Necesidades de Proyecto](./project-needs).

## Flujo del proceso

### 1. Buscar o crear la orden de trabajo

Ingresar a la forma, buscar la orden por nombre o por búsqueda avanzada (por ejemplo, por socio), o crear una nueva con **Nuevo**.

### 2. Revisar la vista previa

Desde la tarjeta, abrir **Fases y líneas** para ver la estructura de la orden. Desde allí se puede crear una **Nueva fase** o agregar una línea a una fase existente.

### 3. Definir las fases

Crear las fases del proyecto. Si la fase trabaja con un proveedor, indicarlo; si no, seleccionar la categoría de producto para que el buscador muestre solo los productos pertinentes.

### 4. Cargar las líneas

Agregar las necesidades del cliente con su producto, cantidad, costo y margen.

### 5. Asignar proveedores

Marcar **Comprado** en las líneas que se abastecen con terceros y seleccionar el proveedor.

### 6. Generar las compras

Ir a [Necesidades de Proyecto](./project-needs), seleccionar las líneas pendientes y generar la orden de compra.

### 7. Analizar la rentabilidad

Revisar la pestaña **Distribución** y la sección **Financiero** para comparar lo planificado, lo comprometido, lo comprado y el margen.

## Ejemplo de uso

Una orden de trabajo para una campaña de producción:

1. Crear una fase con un proveedor directo y otra fase con un segundo proveedor.
2. Crear una fase de producción con la categoría de producto "BTL".
3. En la fase de producción, agregar una línea de "Dirección de arte", cantidad 1, costo 1.000.000 y margen 50 %. El precio de venta resulta 1.500.000.
4. Marcar **Comprado** en las líneas que provee un tercero y seleccionar el proveedor.
5. Ingresar a **Necesidades de Proyecto**, seleccionar las líneas pendientes y generar la orden de compra.
6. Consultar la pestaña **Distribución** para ver el margen planificado y la rentabilidad de la orden.

## Consideraciones importantes

- La forma y la ventana [Orden de Trabajo](./work-order) trabajan sobre los mismos datos; un cambio hecho en una se refleja en la otra.
- Para que el buscador de productos por categoría muestre opciones, los productos deben estar asignados a esa categoría.
- Para que el buscador por proveedor funcione, el producto debe tener definido ese proveedor en su configuración de compras.
- Al generar la orden de compra desde las necesidades, el sistema vincula la línea del proyecto; el proveedor y el precio de costo definidos en la línea deben revisarse en la orden generada, ya que actualmente el precio se completa de forma manual.
- Los importes de **Comprometido** y **Margen** del resumen dependen de las líneas cargadas; con la orden incompleta los totales son parciales.

## Ventanas relacionadas

- [Orden de Trabajo](./work-order)
- [Necesidades de Proyecto](./project-needs)
- [Proyectos](./project)
- [Presupuesto de Proyecto](./project-budget)
- [Navegador de Líneas de Proyectos](./project-lines-browser)
