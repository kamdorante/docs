---
title: Necesidades de Proyecto
category: Documentation
star: 9
sticky: 9
article: false
---

# Necesidades de Proyecto

## Descripción

La forma **Necesidades de Proyecto** muestra, para una orden de trabajo, las líneas que representan lo que el proyecto requiere y cuánto de cada una está planeado, realizado, ordenado y pendiente de comprar. Desde ella se seleccionan las líneas faltantes y se genera la orden de compra de manera dinámica, sin pasar por la línea del proyecto.

## ¿Cuándo se utiliza?

Se utiliza cuando se necesita:

- Ver qué cantidades de cada necesidad ya están planeadas, realizadas y ordenadas.
- Identificar lo que queda pendiente de comprar.
- Generar la orden de compra a partir de las líneas seleccionadas.
- Elegir el proveedor al momento de generar la compra.

## Acceso

Menú: Manejo de Proyecto → Asunto → Necesidades de Proyecto

También se accede desde la orden de trabajo, indicando el número de la orden.

## Columnas de la vista

| Columna | Descripción |
|---|---|
| Línea | Necesidad cargada en la orden de trabajo |
| Cantidad planeada | Cantidad prevista en el proyecto |
| Cantidad realizada | Cantidad ya ejecutada |
| Cantidad ordenada | Cantidad que ya tiene orden de compra |
| Pendiente de comprar | Diferencia que falta ordenar |

La vista muestra cantidades, no costos.

## Acciones disponibles

- **Generar orden de compra**
  Crea la orden de compra con las líneas seleccionadas. Permite elegir el proveedor desde la misma pantalla.

## Flujo del proceso

### 1. Abrir las necesidades de la orden

Ingresar a la forma e indicar el número de la orden de trabajo. Se listan todas sus líneas.

### 2. Revisar lo pendiente

Verificar, por línea, las cantidades planeadas, realizadas y ordenadas. Las líneas internas, que no se compran a terceros, no requieren orden de compra.

### 3. Seleccionar las líneas

Marcar las líneas que faltan por comprar.

### 4. Generar la orden de compra

Ejecutar la generación y elegir el proveedor. El sistema crea la orden de compra vinculada a la línea del proyecto.

### 5. Revisar la orden generada

Verificar el proveedor y el precio de costo en la orden de compra, y completarlos si hace falta.

## Ejemplo de uso

Una orden de trabajo tiene cuatro líneas, una de ellas interna:

1. Ingresar a **Necesidades de Proyecto** con el número de la orden.
2. Revisar que las tres líneas externas muestran cantidad pendiente de comprar.
3. Seleccionarlas y generar la orden de compra, eligiendo el proveedor.
4. En la orden de compra creada, verificar el precio de costo de cada línea.
5. Regresar a la orden de trabajo y confirmar en **Distribución** el monto comprometido.

## Consideraciones importantes

- Al generar la orden de compra, el proveedor y el precio de costo deberían tomarse de la línea del proyecto; actualmente la orden se crea vinculada correctamente, pero el precio queda en cero y debe completarse manualmente en la orden de compra. Se prevé corregirlo.
- Si la línea del proyecto ya tiene proveedor, este se usa al generar la compra; si está vacío, se elige en la pantalla.
- Las compras generadas se reflejan en la pestaña **Distribución** de la [Orden de Trabajo (Forma)](./work-order-form).

## Ventanas relacionadas

- [Orden de Trabajo (Forma)](./work-order-form)
- [Orden de Trabajo](./work-order)
- [Proyectos](./project)
- [Navegador de Líneas de Proyectos](./project-lines-browser)
