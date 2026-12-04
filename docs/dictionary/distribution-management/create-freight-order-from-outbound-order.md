---
title: Crear Orden de Flete desde Orden de Salida
category: Documentation
star: 9
sticky: 9
article: false
---

# Crear Orden de Flete desde Orden de Salida

## Descripción

El visor inteligente **Crear Orden de Flete desde Orden de Salida** permite seleccionar una o varias [Órdenes de Salida](./outbound-order) ya completas y generar a partir de ellas una [Orden de Flete](./freight-order), asignando el chofer y el vehículo que realizarán el recorrido.

El visor muestra únicamente las Órdenes de Salida que todavía no están asignadas a una Orden de Flete, de modo que no se puede despachar dos veces el mismo documento.

## ¿Cuándo se utiliza?

Se utiliza cuando la organización necesita:

- Asignar un **chofer** y un **vehículo** a las Órdenes de Salida del día.
- Armar el recorrido de entrega de un conjunto de Órdenes de Salida.
- Definir el **costo del flete** del recorrido al momento de crearlo.
- Dejar las entregas disponibles para el chofer en la [Aplicación de Entrega de Flete](./freight-delivery-app).

## Acceso

Menú: Gestión de Distribución → Crear Orden de Flete desde Orden de Salida

## Criterios de búsqueda

El visor lista las Órdenes de Salida que cumplen estas condiciones:

- Están en estado **Completo**.
- **No están incluidas** en una Orden de Flete activa. Las que están en una Orden de Flete anulada o reversada vuelven a aparecer.

Los filtros disponibles permiten acotar la lista, por ejemplo por número de documento, fecha de la transacción, almacén, transportista o vendedor.

## Columnas de resultado

| Columna | Descripción |
|---|---|
| Orden de Salida | Documento de origen que se va a despachar |
| Número de Documento | Número del documento de la Orden de Salida |
| Fecha de Transacción | Fecha de la Orden de Salida |
| Fecha de Picking | Fecha en que se preparó la mercadería |
| Fecha de Envío | Fecha prevista de envío |
| Almacén | Almacén desde el que sale la mercadería |
| Descripción | Descripción de la Orden de Salida |
| Peso | Peso total de la orden |
| Volumen | Volumen total de la orden |
| Transportista | Transportista asignado a la Orden de Salida |

## Parámetros

Al ejecutar el visor se solicitan los datos de la Orden de Flete que se va a generar:

| Parámetro | Descripción | Obligatorio |
|---|---|---|
| Tipo de Documento | Tipo de documento de la Orden de Flete | No |
| Fecha del Documento | Fecha de la Orden de Flete. Por defecto, la fecha actual | No |
| Fecha de Pedido | Fecha de pedido a registrar en la orden | No |
| Acción del Documento | Acción a aplicar sobre la Orden de Flete generada. Por defecto, **Completar** | No |
| Transportista | Método o empresa de transporte | No |
| Chofer | Conductor que realizará el recorrido y recibirá la notificación | No |
| Vehículo | Vehículo asignado al recorrido | No |
| Sobrescribir Regla de Costo de Flete | Permite definir una regla de costo distinta a la de las órdenes seleccionadas | No |
| Regla de Costo de Flete | Método de cálculo del costo. Se muestra solo si se sobrescribe la regla | No |
| Importe de Flete | Importe fijo del flete. Se muestra cuando la regla de costo es de importe fijo | No |
| Categoría de Flete | Categoría para calcular el flete. Se muestra cuando la regla de costo no es por línea | No |

## Flujo del proceso

### 1. Abrir el visor

Ingresar a **Crear Orden de Flete desde Orden de Salida**. El visor lista las Órdenes de Salida completas que aún no tienen una Orden de Flete.

### 2. Seleccionar las Órdenes de Salida

Filtrar si es necesario y marcar las Órdenes de Salida que se despacharán en el mismo recorrido.

### 3. Ejecutar y completar los parámetros

Ejecutar el proceso e indicar el **chofer**, el **vehículo** y, si corresponde, el transportista y la regla de costo de flete.

### 4. Revisar la Orden de Flete generada

El sistema crea la [Orden de Flete](./freight-order) con una línea por cada entrega de las Órdenes de Salida seleccionadas. Si la acción del documento es **Completar**, la orden queda completa y el chofer recibe la notificación.

### 5. Entregar

El chofer realiza las entregas desde la [Aplicación de Entrega de Flete](./freight-delivery-app).

## Ejemplo de uso

Una empresa despacha por la mañana tres Órdenes de Salida con un mismo camión:

1. Abre **Crear Orden de Flete desde Orden de Salida** y filtra por la fecha del día.
2. Selecciona las tres Órdenes de Salida.
3. Ejecuta el proceso, selecciona el chofer y el vehículo, y deja la acción **Completar**.
4. El sistema genera la Orden de Flete con todas las entregas.
5. El chofer recibe la notificación y abre el recorrido desde la aplicación.
6. Las tres Órdenes de Salida dejan de aparecer en el visor, porque ya están asignadas a una Orden de Flete.

## Preguntas frecuentes

### Una Orden de Salida no aparece en el visor. ¿Qué se revisa?

Se revisa que:

1. La Orden de Salida esté en estado **Completo**.
2. No esté ya incluida en una Orden de Flete activa. Si lo está, se debe anular o reversar esa Orden de Flete para que vuelva a estar disponible.

### El chofer no recibe la notificación. ¿Qué se revisa?

Se revisa que el chofer esté asociado a un usuario con tipo de notificación que incluya redes sociales, y que la Orden de Flete haya quedado en estado **Completo**. Ver [Orden de Flete](./freight-order).

### ¿Se puede generar la Orden de Flete desde otros documentos?

Sí. Existen visores equivalentes para generarla desde una **Orden de Venta**, una **Orden de Distribución**, los **paquetes** de una entrega y las **líneas** de la Orden de Salida.

## Consideraciones importantes

- Las Órdenes de Salida deben estar **completas** para poder incluirse en una Orden de Flete.
- Una Orden de Salida no puede estar en dos Órdenes de Flete activas.
- Para que el chofer vea el recorrido y reciba la notificación, el chofer debe estar asociado a un usuario del sistema.
- La regla de costo de flete de la Orden de Flete se toma de las órdenes seleccionadas, salvo que se marque **Sobrescribir Regla de Costo de Flete**.
- Al completar la Orden de Flete, las entregas quedan listas para que el chofer las confirme desde la aplicación.

## Ventanas relacionadas

- [Orden de Flete](./freight-order)
- [Aplicación de Entrega de Flete](./freight-delivery-app)
- [Orden de Salida](./outbound-order)
- [Generar Picking y Entregas desde Orden de Salida](./outbound-order-lines-to-pick-and-ship)
- [Orden de Distribución](./distribution-order)
