---
title: Orden de Flete
category: Documentation
star: 9
sticky: 9
article: false
---

# Orden de Flete

## Descripción

La ventana **Orden de Flete** es el documento transaccional que agrupa las entregas que un **chofer** realiza con un **vehículo** en un mismo recorrido. Cada Orden de Flete contiene una o más líneas, y cada línea representa un paquete o un destino a entregar, con su cliente, su dirección, su peso, su volumen y, cuando corresponde, su importe de flete.

Es el puente entre el despacho desde el almacén y la entrega al cliente: al completar la Orden de Flete, el chofer asignado recibe una notificación y puede ver y confirmar sus entregas desde la [Aplicación de Entrega de Flete](./freight-delivery-app), registrando la evidencia de cada una.

## ¿Cuándo se utiliza?

Se utiliza cuando la organización necesita:

- Asignar un **chofer** y un **vehículo** a un conjunto de entregas.
- Hacer seguimiento de qué líneas de un recorrido están entregadas y cuáles siguen pendientes.
- Registrar el **importe del flete** de cada entrega o del recorrido completo.
- Facturar el flete a los clientes o al transportista que realizó el traslado.
- Conservar la **evidencia de entrega** (fotos, fecha y hora, ubicación) asociada a cada línea.

## Acceso

Menú: Gestión de Distribución → Orden de Flete

También se genera automáticamente desde los visores de creación, que arman la Orden de Flete a partir de documentos ya existentes. El más utilizado se explica en [Crear Orden de Flete desde Orden de Salida](./create-freight-order-from-outbound-order).

## Pestañas

### Orden de Flete

Encabezado del documento. Define quién realiza el recorrido y de qué documento proviene:

- **Tipo de Documento, Número y Fecha**
  Identifican la Orden de Flete. El número se asigna automáticamente.

- **Chofer**
  Conductor responsable del recorrido. Es quien recibe la notificación al completar la orden y quien ve el recorrido en la aplicación.

- **Vehículo**
  Vehículo con el que se realiza el recorrido.

- **Transportista**
  Método o empresa de transporte utilizado.

- **Regla de Costo de Flete y Categoría de Flete**
  Definen cómo se calcula el costo del flete.

- **Importe de Flete**
  Costo total del flete del recorrido.

- **Orden de Salida, Orden de Venta u Orden de Distribución**
  Documento de origen desde el cual se generó la Orden de Flete.

- **Estado del Documento**
  Controla el ciclo de vida: Borrador, Completo, Anulado.

### Línea de Orden de Flete

Detalle de cada entrega del recorrido:

- **Número de Línea**
  Orden en que figura la entrega dentro del recorrido.

- **Socio del Negocio**
  Cliente al que se entrega.

- **Ubicación de Origen y de Destino**
  Dirección desde donde sale la mercadería y dirección del cliente. Cuando las direcciones tienen sus coordenadas configuradas, la aplicación puede mostrar la ruta.

- **Producto, Peso y Volumen**
  Datos de lo que se entrega. Cuando la entrega se organiza por paquetes, el detalle muestra el paquete y no necesariamente los productos que contiene.

- **Importe de Flete y Facturado**
  Importe del flete de la línea e indicador de si se factura.

- **Entregado**
  Indica si la línea ya fue entregada al cliente.

- **Fecha de Entrega y Descripción**
  Fecha y hora en que se confirmó la entrega, y el texto que el chofer ingresó al confirmarla.

- **Adjuntos**
  Fotos y archivos con la evidencia de la entrega.

## Acciones disponibles

- **Completar**
  Finaliza la Orden de Flete. El chofer asignado recibe la notificación y sus entregas quedan disponibles en la aplicación.

- **Imprimir Orden de Flete**
  Genera el documento impreso del recorrido.

- **Confirmar Entrega de Flete**
  Confirma desde el ERP las entregas de una o varias órdenes, y genera las entregas de mercadería de los paquetes pendientes.

- **Generar Factura de Venta desde Orden de Flete**
  Factura al cliente las líneas marcadas como facturables.

- **Generar Factura de Compra desde Orden de Flete**
  Registra la factura del transportista por el flete de las órdenes completadas.

## Flujo del proceso

### 1. Generar la Orden de Flete

Crearla desde la Orden de Salida u otro documento de origen con el visor correspondiente, indicando el chofer y el vehículo. Ver [Crear Orden de Flete desde Orden de Salida](./create-freight-order-from-outbound-order).

### 2. Revisar y completar

Verificar el chofer, el vehículo y las líneas del recorrido, y ejecutar la acción **Completar**.

### 3. Notificar al chofer

Al completarse la orden, el chofer asociado recibe la notificación con el número de la Orden de Flete. Al abrirla, accede directamente a la pantalla de entregas.

### 4. Realizar las entregas

El chofer confirma cada entrega desde la aplicación, agregando la evidencia. Cada confirmación actualiza la línea en el ERP. Ver [Aplicación de Entrega de Flete](./freight-delivery-app).

### 5. Dar seguimiento

La Orden de Flete se puede consultar en cualquier momento desde el ERP para ver, línea por línea, cuáles están entregadas y cuáles pendientes, con su fecha de entrega, descripción y adjuntos.

### 6. Facturar el flete

Una vez completadas las entregas, generar las facturas del flete correspondientes.

## Ejemplo de uso

Una orden de flete con cuatro entregas:

1. Se genera la Orden de Flete desde una Orden de Salida, asignando el chofer y el vehículo.
2. Se completa la orden y el chofer recibe la notificación en su dispositivo.
3. El chofer entrega dos paquetes durante la mañana y confirma cada uno con su foto.
4. En el ERP, la Orden de Flete muestra dos líneas entregadas, con fecha, hora y adjuntos, y dos pendientes.
5. Al día siguiente el chofer entrega las dos restantes. Todas las líneas quedan marcadas como entregadas.
6. Se factura el flete del recorrido.

## Preguntas frecuentes

### El chofer no recibe la notificación al completar la Orden de Flete. ¿Qué se revisa?

Deben cumplirse estas condiciones:

1. El **chofer** de la orden debe estar asociado a un usuario.
2. En ese usuario, el **Tipo de Notificación** debe incluir la notificación por **redes sociales**: sirve la opción de redes sociales sola o cualquier combinación que la contenga, como *correo electrónico y redes sociales* o *todos los medios*. Si solo está configurado el correo electrónico, la notificación no llega.
3. La Orden de Flete debe estar en estado **Completo**.

### La aplicación no muestra la ruta de las entregas. ¿Por qué?

La ruta se arma con las coordenadas de las direcciones. Si la dirección de destino no tiene sus coordenadas configuradas, la aplicación solo muestra la ubicación actual del chofer. Hay que cargar las coordenadas en la ubicación del cliente.

### ¿Se pueden ver las coordenadas donde se entregó?

La aplicación registra la ubicación del chofer al confirmar cada entrega, como parte de la auditoría de la línea. Esa información se guarda con el registro y no se muestra como un campo en pantalla.

### ¿Cómo sé qué líneas de una orden ya fueron entregadas?

Cada línea tiene el indicador **Entregado**, además de la fecha y la hora de entrega y el texto ingresado por el chofer al confirmarla.

## Consideraciones importantes

- Una Orden de Salida, Orden de Venta u Orden de Distribución **no puede tener dos Órdenes de Flete activas** al mismo tiempo. Solo se puede generar una nueva si la anterior está anulada o reversada.
- El **chofer** debe estar asociado a un usuario del sistema para ver su recorrido en la aplicación.
- La entrega se organiza por **paquetes**: la línea de la orden identifica al cliente, el peso y el destino, pero no necesariamente los productos que contiene.
- Las líneas ya confirmadas conservan su evidencia aunque la orden se consulte días después.
- Una misma línea no se puede facturar dos veces: los visores de facturación solo muestran las líneas que aún no tienen factura.

## Ventanas relacionadas

- [Crear Orden de Flete desde Orden de Salida](./create-freight-order-from-outbound-order)
- [Aplicación de Entrega de Flete](./freight-delivery-app)
- [Orden de Salida](./outbound-order)
- [Orden de Distribución](./distribution-order)
- [Categoría de Flete](../material-management/material-rules/freight-category)
- [Transportista](../material-management/material-rules/shipper)
