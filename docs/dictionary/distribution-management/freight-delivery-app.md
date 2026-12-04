---
title: Aplicación de Entrega de Flete
category: Documentation
star: 9
sticky: 9
article: false
---

# Aplicación de Entrega de Flete

## Descripción

La **Aplicación de Entrega de Flete** (Freight Delivery) es la aplicación de la solución de distribución pensada para el **chofer**. Desde su dispositivo, el chofer ve las [Órdenes de Flete](./freight-order) que tiene asignadas, consulta el recorrido, confirma cada entrega y deja como **evidencia** una foto, la fecha, la hora y la ubicación donde se realizó.

Cada confirmación se refleja de inmediato en el ERP, de modo que la oficina puede seguir el avance del recorrido línea por línea.

## ¿Cuándo se utiliza?

Se utiliza cuando el chofer necesita:

- Ver las entregas del día, de la semana o del mes, y cuáles están pendientes.
- Conocer los destinos y llegar a ellos con la ayuda de un mapa.
- Confirmar una entrega indicando un comentario y adjuntando fotos como evidencia.
- Identificar rápidamente un paquete mediante el escaneo de su código QR.

## Acceso

Desde la pantalla de inicio de la aplicación, seleccionar **Entrega de Flete** (el ícono del camión). El chofer ingresa con su usuario y la aplicación carga automáticamente el rol y la configuración de la compañía.

## Requisitos previos

Para que el chofer pueda usar la aplicación deben cumplirse estas condiciones:

- El **chofer** debe estar registrado y **asociado a un usuario** del sistema.
- La [Orden de Flete](./freight-order) debe estar **completa**.
- Para recibir el aviso de una nueva orden, el usuario debe tener un **Tipo de Notificación** que incluya **redes sociales**: sirve esa opción sola o en combinación, por ejemplo *correo electrónico y redes sociales* o *todos los medios*. Si solo tiene correo electrónico, no recibe la notificación.
- Para ver la ruta, las direcciones de destino deben tener sus **coordenadas** configuradas en la ubicación.

## Pantalla principal

La pantalla principal lista las Órdenes de Flete del chofer. Cada una muestra el número de orden, la fecha y la cantidad de paquetes, y puede ampliarse para ver el detalle.

### Filtros

- **Hoy**, **Semana** y **Mes**
  Muestran las órdenes del período seleccionado.

- **Pendientes**
  Muestra las órdenes que tienen entregas por realizar.

- **Entregadas**
  Muestra las órdenes cuyas entregas ya fueron confirmadas.

- **Número de orden**
  Permite buscar una orden específica.

### Información de la orden

Al abrir una orden, la opción **Información** muestra el resumen del recorrido: el total de entregas, cuántas están entregadas y cuántas pendientes, y los destinos a visitar.

## Ruta y navegación

Cuando las direcciones tienen coordenadas, la aplicación muestra los puntos de entrega y sugiere una ruta que parte de la ubicación actual del chofer, pasa por los destinos y vuelve al punto de origen. Desde cada destino se puede abrir el mapa del dispositivo para ver cómo llegar.

Para que la aplicación pueda partir de la ubicación actual, el chofer debe **activar la ubicación** del dispositivo.

## Confirmar una entrega

### 1. Abrir la entrega

Desde la orden, seleccionar la línea que se va a entregar. Se muestra el cliente, la dirección, el peso y la ubicación de origen y de destino.

::: info Entrega por paquetes
La orden se organiza por paquetes. La línea indica el cliente, el peso y el destino, pero no necesariamente los productos que contiene el paquete.
:::

### 2. Agregar la evidencia

Seleccionar **Agregar evidencia** y tomar una foto, o elegirla desde la galería. Se pueden agregar varias. Las imágenes se adjuntan a la línea de la orden.

### 3. Confirmar la entrega

Seleccionar **Confirmar entrega**, ingresar un comentario (por ejemplo, el detalle de lo entregado) y aceptar. La aplicación completa automáticamente:

- La **fecha y la hora** de la entrega.
- El **comentario** ingresado, que queda en la descripción de la línea.
- La **ubicación** del chofer en ese momento, para auditoría.
- El indicador **Entregado** de la línea.

### 4. Continuar con las pendientes

Al volver a la orden, la aplicación muestra las cantidades entregadas y pendientes, y el chofer sigue con la entrega siguiente.

## Escanear un código QR

El botón de escaneo permite leer el código QR de un paquete. La aplicación busca automáticamente la línea de la orden que le corresponde, lo que agiliza la entrega y evita equivocaciones.

## Seguimiento desde el ERP

Desde la [Orden de Flete](./freight-order) en el ERP se puede ver, línea por línea:

- Si fue **entregada** o está pendiente.
- La **fecha y la hora** de entrega.
- El **comentario** ingresado por el chofer.
- Las **fotos** adjuntas como evidencia.
- La ubicación registrada al momento de la entrega, que se conserva como respaldo de auditoría.

La orden también puede gestionarse desde el ERP, por ejemplo confirmando entregas de forma masiva.

## Flujo del proceso

### 1. Crear y completar la Orden de Flete

La oficina genera la orden, asigna el chofer y el vehículo, y la completa. Ver [Crear Orden de Flete desde Orden de Salida](./create-freight-order-from-outbound-order).

### 2. Recibir la notificación

El chofer recibe el aviso con el número de la orden. Al abrirlo, la aplicación muestra directamente la pantalla de entregas.

### 3. Revisar el recorrido

El chofer consulta las entregas del día y la ruta sugerida.

### 4. Entregar y confirmar

En cada destino, agrega la evidencia y confirma la entrega.

### 5. Controlar el avance

El chofer y la oficina verifican que todas las líneas estén entregadas.

## Ejemplo de uso

Un chofer recibe una orden con cuatro entregas:

1. Recibe la notificación de la nueva orden y la abre.
2. Activa la ubicación y consulta la ruta sugerida entre los cuatro destinos.
3. En el primer destino escanea el código QR del paquete, toma una foto y confirma la entrega con el comentario "Entrega realizada".
4. Repite el proceso con los otros paquetes. La aplicación muestra tres entregadas y una pendiente.
5. La oficina consulta la Orden de Flete en el ERP y ve las líneas entregadas, con su fecha, comentario y fotos.

## Preguntas frecuentes

### No me llega la notificación de la orden. ¿Qué reviso?

Debe cumplirse que el chofer esté asociado a su usuario, que la Orden de Flete esté **completa** y que el **Tipo de Notificación** del usuario incluya redes sociales, sola o combinada con otros medios.

### La aplicación solo muestra "mi ubicación actual" y no la ruta. ¿Por qué?

La dirección de destino no tiene coordenadas. Hay que cargarlas en la ubicación del cliente para que la aplicación pueda armar el recorrido.

### ¿Puedo agregar más de una foto a una entrega?

Sí. Se pueden tomar varias fotos o elegirlas desde la galería, y todas quedan adjuntas a la línea.

### ¿Qué cantidades veo al entregar parcialmente?

La aplicación muestra el total de entregas, las entregadas y las pendientes, y se actualiza al confirmar cada una.

## Consideraciones importantes

- La confirmación de cada entrega registra la fecha, la hora, el comentario y la ubicación, por lo que sirve como respaldo ante reclamos.
- La orden debe estar completa para que aparezca en la aplicación.
- La notificación depende de la configuración del usuario del chofer, no de la Orden de Flete.
- Las entregas ya confirmadas conservan su evidencia aunque se consulten días después.
- El chofer solo ve las órdenes asignadas a su usuario.

## Ventanas relacionadas

- [Orden de Flete](./freight-order)
- [Crear Orden de Flete desde Orden de Salida](./create-freight-order-from-outbound-order)
- [Orden de Salida](./outbound-order)
- [Aplicaciones de la Página de Inicio](../../devices/landing-page-apps)
