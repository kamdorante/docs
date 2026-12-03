---
title: Portal de Atención al Cliente
category: Documentation
star: 9
sticky: 9
article: false
---

# Portal de Atención al Cliente

## Descripción

El **Portal de Atención al Cliente** es la plataforma de tickets de Solop desde donde los clientes pueden crear y dar seguimiento a sus solicitudes de **soporte, errores, mejoras o capacitación**, sin salir de su instancia. Cada ticket queda registrado como una [Solicitud](./request) del sistema y es atendido por el equipo de soporte, que responde y comenta directamente sobre él.

El portal reúne en una sola pantalla un **panel de control** con indicadores del mes, un **listado de tickets** con búsqueda, filtros y agrupaciones, y el **detalle de cada ticket** con sus comentarios, su actividad y el tiempo consumido.

## ¿Cuándo se utiliza?

Se utiliza cuando se necesita:

- Reportar un error o una consulta de soporte al equipo de Solop.
- Solicitar una mejora, una capacitación o documentación sobre una funcionalidad.
- Conocer el estado de los tickets abiertos y cuántos soportes y errores se resolvieron en el mes.
- Controlar las horas de soporte consumidas en el mes en curso.
- Identificar qué tickets están pendientes de validación por parte del equipo del cliente.
- Agregar comentarios, adjuntos o cambiar el estado de un ticket existente.

## Acceso

Desde la **Página de Inicio** de la instancia, seleccionar la aplicación **Atención al Cliente**. La visibilidad de esta aplicación se define por rol (ver [Aplicaciones de la Página de Inicio](../../devices/landing-page-apps)).

El portal está disponible en modo claro y en modo oscuro, con la misma funcionalidad en ambos.

## Panel de control

Al ingresar se muestra el **panel de control**, con los siguientes indicadores:

- **Tickets abiertos**
  Cantidad de tickets que tiene abiertos actualmente.

- **Soportes resueltos del mes**
  Acumulado de soportes resueltos en el mes en curso. Se reinicia cada mes.

- **Errores resueltos del mes**
  Acumulado de errores resueltos en el mes en curso. Se reinicia cada mes.

- **Tickets abiertos por estado**
  Resumen de la distribución de los tickets abiertos según su estado.

- **Horas del mes**
  Control de las horas de soporte consumidas en el mes en curso.

- **Tickets por prioridad de usuario**
  Reparto de las solicitudes según la prioridad definida por el usuario.

- **Tickets por validar**
  Enlace a los tickets que están asignados a un usuario del equipo del cliente, para identificar cuáles esperan su validación y hace cuánto tiempo.

- **Tickets abiertos por tipo**
  Distribución de los tickets abiertos según su tipo (soporte, error, mejora, capacitación).

- **Actividad del mes**
  Histórico diario del mes en curso con los comentarios realizados y los cambios de estado de las solicitudes.

## Crear una nueva solicitud

El botón **Nueva Solicitud**, ubicado arriba a la derecha, abre un panel lateral para crear el ticket.

### Campos de la solicitud

| Campo | Descripción | Obligatorio |
|---|---|---|
| Asunto | Tema del soporte que se está reportando | Sí |
| Tipo | Clasificación del ticket: soporte, error, mejora, capacitación, entre otros | Sí |
| Resolución | Cómo se espera que se resuelva (por ejemplo, un caso de uso, una verificación exitosa o la solución de un error que impide continuar) | No |
| Descripción | Detalle de la solicitud, que puede escribirse libremente o completarse con una plantilla | No |
| Adjuntos | Imágenes, planillas u otros archivos de cualquier tipo | No |

### Plantillas de descripción

La descripción puede completarse con una **plantilla**. Es posible definir plantillas distintas, e incluso una por tipo de solicitud. La plantilla de **soporte** guía al usuario para completar:

- Descripción del problema.
- Detalle de lo sucedido.
- Acción realizada.
- Resultado obtenido.
- Auditoría del documento.

::: tip Auditoría del documento
La auditoría del documento puede copiarse y pegarse desde la ventana de origen. Así el equipo de soporte conoce la ubicación exacta del caso reportado. Ver [Copiar Auditoría de un Documento](../basic-rules/copy-document-audit).
:::

### Adjuntar archivos

Los archivos pueden **arrastrarse y soltarse** sobre la descripción, o agregarse con la opción **Adjuntar archivo**. Se admite cualquier tipo de archivo.

## Seguimiento de un ticket

Al crear la solicitud, el ticket queda asignado automáticamente al equipo de soporte, que responde y comenta sobre él. Al abrir un ticket se muestran:

- **Datos de la solicitud**
  Asunto, tipo, estado, prioridad y demás datos del ticket.

- **Tiempo estimado y tiempo consumido**
  Cuando corresponde, se visualizan de forma rápida en el propio ticket.

- **Comentarios**
  Histórico completo de comentarios. Al agregar uno, el equipo de soporte es notificado.

- **Actividad**
  Registro de cambios de estado y demás movimientos del ticket.

- **Solicitudes relacionadas**
  Permite vincular otros tickets y verlos en conjunto.

### Acciones sobre un ticket

- **Comentar**
  Escribir un comentario en el ticket. Se informa al equipo de soporte.

- **Cambiar el estado**
  Se modifica directamente desde el ticket, con la ayuda de íconos que facilitan identificar la situación.

- **Definir la prioridad del usuario**
  Indica la prioridad que el cliente desea asignar a la petición.

- **Copiar el enlace**
  Obtiene el enlace directo al ticket para compartirlo por cualquier canal.

- **Abrir el hilo de Discord**
  Si el ticket tiene un hilo asociado, permite navegar directamente a él.

::: info Contrato de soporte avanzado
Según el contrato, quienes cuentan con **soporte avanzado** pueden crear desde el portal un hilo en Discord vinculado a la solicitud, para dar seguimiento al tema en ese canal.
:::

## Listado de tickets

El listado permite consultar todos los tickets y trabajar con ellos de forma masiva.

### Búsqueda

El panel de búsqueda permite buscar por **nombre**: se escribe el texto y se confirma con **Enter**. También se puede buscar por otros criterios, como el **tipo** (por ejemplo, solo errores). El ícono de limpieza quita los filtros y vuelve a mostrar todos los tickets.

### Vistas

Es posible crear diferentes **vistas** para visualizar los tickets según distintos criterios, por ejemplo: toda la actividad, por período, o los que se movieron hoy.

### Agrupación

Los tickets pueden agruparse por un campo, por ejemplo por **estado**, y agregar un segundo nivel de agrupación. Esto permite ver de forma sencilla cuál es la situación de, por ejemplo, todos los errores reportados.

### Columnas

El listado permite agregar columnas para ampliar la información de cada ticket, entre ellas:

- Fecha de creación.
- Fecha de actualización.
- Si ya está facturado.
- Si tiene hitos.
- Responsable.

### Acciones masivas

Desde el listado se pueden seleccionar varios tickets y cambiar su estado en lote.

## Flujo del proceso

### 1. Ingresar al portal

Desde la Página de Inicio de la instancia, seleccionar **Atención al Cliente**.

### 2. Revisar el panel de control

Consultar los tickets abiertos, los soportes y errores resueltos del mes y las horas consumidas.

### 3. Crear la solicitud

Pulsar **Nueva Solicitud**, completar el asunto y el tipo (obligatorios), y agregar la resolución esperada, la descripción y los adjuntos que correspondan.

### 4. Completar la descripción con una plantilla

Seleccionar la plantilla del tipo de solicitud y completar el problema, lo sucedido, la acción realizada, el resultado y la auditoría del documento.

### 5. Crear el ticket

Confirmar con **Crear**. El ticket queda registrado, asignado al equipo de soporte, y se informa su creación.

### 6. Dar seguimiento

Abrir el ticket para ver los comentarios y la actividad, agregar comentarios, adjuntar archivos o cambiar el estado según corresponda.

### 7. Validar y cerrar

Los tickets asignados al equipo del cliente aparecen en **Tickets por validar** del panel de control. Una vez validada la solución, se actualiza su estado.

## Ejemplo de uso

Un usuario detecta que un documento no completa correctamente:

1. Ingresa a **Atención al Cliente** desde la Página de Inicio.
2. Pulsa **Nueva Solicitud** e ingresa el asunto "Error al completar documento".
3. Selecciona el tipo **Error**.
4. En la descripción, elige la **plantilla de soporte** y completa el problema, lo sucedido, la acción realizada y el resultado obtenido.
5. Copia la auditoría del documento desde la ventana de origen y la pega en la plantilla.
6. Arrastra una captura de pantalla para adjuntarla.
7. Pulsa **Crear**. El ticket queda asignado al equipo de soporte.
8. Más tarde abre el ticket, lee la respuesta del equipo y agrega un comentario con la información solicitada.
9. Cuando el problema queda resuelto, valida la solución y actualiza el estado del ticket.

## Preguntas frecuentes

### ¿Cuáles campos son obligatorios al crear una solicitud?

Solo el **Asunto** y el **Tipo**. El resto de los campos (resolución, descripción y adjuntos) son opcionales.

### ¿Cómo informo la ubicación exacta donde ocurre el problema?

Usando la plantilla de soporte en la descripción, que incluye el apartado **Auditoría del documento**. Se copia la auditoría desde la ventana donde ocurre el caso y se pega allí.

### ¿Qué tipos de archivo puedo adjuntar?

Cualquiera: imágenes, planillas y otros documentos. Se pueden arrastrar y soltar sobre la descripción o agregar con **Adjuntar archivo**.

### ¿Cómo comparto un ticket con otra persona?

Con la acción **Copiar enlace** del ticket. El enlace puede enviarse por cualquier canal.

### ¿Cómo sé qué tickets esperan mi validación?

En el panel de control, en **Tickets por validar**, se listan los tickets asignados a un usuario del equipo del cliente y el tiempo que llevan asignados.

### ¿Puedo cambiar el estado de varios tickets a la vez?

Sí. Desde el listado se seleccionan los tickets y se cambia el estado de forma masiva.

## Consideraciones importantes

- Cada ticket del portal corresponde a una [Solicitud](./request) del sistema, por lo que los comentarios, estados y asignaciones se reflejan en ambos lugares.
- Los comentarios agregados desde el portal se **informan automáticamente** al equipo de soporte.
- Los contadores de **soportes y errores resueltos** se reinician mes a mes.
- El indicador **Actividad del mes** se calcula a partir de los comentarios y los cambios de estado de las solicitudes creadas.
- La creación del hilo de Discord desde el portal depende del contrato de soporte del cliente.
- Las plantillas de descripción pueden definirse por tipo de solicitud, de modo que cada tipo muestre los datos que se necesitan para atenderlo.
- Un tipo de solicitud, un estado o una prioridad deben existir previamente en el sistema para poder seleccionarse en el ticket.

## Ventanas relacionadas

- [Solicitud](./request)
- [Registro de Horas en Solicitudes](./register-worked-hours)
- [Tipo de Solicitud Estándar](./standard-request-type)
- [Solicitud Estándar](./standard-request)
- [Plantilla de Notificación por Evento](./event-notice-template)
- [Plantilla de Correo](./mail-template)
- [Aplicaciones de la Página de Inicio](../../devices/landing-page-apps)
