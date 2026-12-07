---
title: Vincular un CAE a Otras Sucursales (Invoicy)
category: Documentation
star: 9
sticky: 9
article: false
---

# Vincular un CAE a Otras Sucursales (Invoicy)

## Descripción

Cada **CAE** (Constancia de Autorización de Emisión) autoriza un rango de numeración para un **tipo de CFE** y una **serie** determinados. Cuando la empresa agrega una **nueva sucursal** en Invoicy, esa sucursal no puede emitir hasta que se le asigne un rango de alguno de los CAE vigentes de la empresa.

La acción **Vincular a otras sucursales** permite compartir un mismo CAE entre varias sucursales de la misma empresa, asignando a cada una un **rango** de numeración propio dentro del CAE, sin necesidad de importar un CAE nuevo.

Esta funcionalidad no se opera desde Solop: se opera directamente en el **panel de Invoicy**.

## ¿Cuándo se utiliza?

Se utiliza cuando la organización necesita:

- Habilitar la emisión de CFE en una **sucursal nueva** usando un CAE que la empresa ya tiene cargado.
- Repartir la numeración de un CAE entre **varias sucursales** o puntos de emisión.
- Agregar o ajustar el **rango** de numeración que utiliza una sucursal dentro de un CAE.

## Acceso

**Panel de Invoicy** → **Inicio** → **Panel de Control** → **CAE** → **Lista de CAEs** → ícono **Vincular a otras sucursales** (carpeta) del CAE que se quiere compartir.

## Pantallas involucradas

### Lista de CAEs

Muestra todos los CAE cargados en la empresa. Permite filtrar por número inicial, número final, fecha de vencimiento y tipo de CAE (especial o estándar). Cada fila representa un CAE e incluye:

- **Nro. de Constancia**
  Identificador del CAE autorizado por DGI.

- **Tipo del CFE**
  Documento que autoriza el CAE (por ejemplo, Nota de Crédito de e-Factura, e-Factura en contingencia, e-Ticket en contingencia).

- **Serie, N° Inicial y N° Final**
  Serie y rango de numeración autorizados.

- **Disponibles**
  Cantidad de números que todavía no se utilizaron.

- **Vencimiento**
  Fecha hasta la cual el CAE es válido.

Al inicio de cada fila hay íconos de acción: **editar**, **eliminar**, **Vincular a otras sucursales** y **deshabilitar**.

Sobre la lista se encuentran los botones **Buscar**, **Importar CAE** y **Nuevo CAE de contingencia**.

### Sucursales del CAE

Se abre al pulsar **Vincular a otras sucursales**. Muestra un texto resumen del CAE (tipo de CFE, serie, cantidad autorizada, numeración inicial y final, fecha de autorización y de vencimiento) y la lista de rangos asignados a cada sucursal:

| Columna | Descripción |
|---------|-------------|
| Nombre del rango | Nombre con el que se identifica el rango asignado |
| N° Inicial | Primer número del rango |
| N° Final | Último número del rango |
| Disponibles | Números del rango que todavía no se utilizaron |
| Próximo Nro a utilizar | Número que tomará el próximo CFE emitido con ese rango |
| Tipo de emisión utilizado por el rango | Forma de emisión del rango (por ejemplo, Web Service) |

Cada rango tiene íconos para **editar**, **eliminar** y **deshabilitar**. Sobre la lista está el botón **Agregar rango**.

## Acciones disponibles

- **Agregar rango**
  Crea un nuevo rango dentro del CAE para asignarlo a una sucursal.

- **Editar**
  Abre el rango para modificar su numeración y las sucursales vinculadas. Desde aquí se agrega la sucursal nueva.

- **Guardar**
  Confirma el vínculo. Hasta que no se guarda, la sucursal no queda habilitada.

- **Volver**
  Regresa a la pantalla anterior sin aplicar cambios pendientes.

## Flujo del proceso

### 1. Ingresar al Panel de Control

Iniciar sesión en Invoicy y, desde el menú lateral, ir a **Panel de Control**.

### 2. Abrir la lista de CAEs

En la sección **Empresa**, pulsar **CAE**. Se abre la **Lista de CAEs** con los CAE disponibles para cada tipo de CFE.

### 3. Ubicar el CAE del tipo de documento

Buscar el CAE correspondiente al **tipo de CFE** que la nueva sucursal necesita emitir (por ejemplo, Nota de Crédito de e-Factura). Usar los filtros y el selector de cantidad de registros si la lista es extensa.

### 4. Vincular a otras sucursales

En la fila del CAE, pulsar el ícono **Vincular a otras sucursales**. Se abre la pantalla **Sucursales del CAE** con los rangos ya asignados.

### 5. Editar el rango

Pulsar el ícono **Editar** del rango que se quiere compartir.

### 6. Agregar la sucursal nueva

Buscar la **nueva sucursal** en el selector y pulsar **Agregar**. La sucursal queda incorporada a la lista de sucursales vinculadas al rango.

### 7. Guardar

Pulsar **Guardar** al final de la pantalla. A partir de ese momento la sucursal puede emitir ese tipo de CFE con la numeración del rango.

### 8. Repetir para cada tipo de CFE

El vínculo es **por CAE**, es decir, por tipo de CFE. Repetir los pasos 3 a 7 con cada CAE que la sucursal nueva necesite (e-Factura, e-Ticket, notas de crédito, contingencia, etc.).

## Ejemplo de uso

Habilitar una sucursal nueva para emitir notas de crédito de e-Factura:

1. Ingresar a **Panel de Control → CAE**.
2. Ubicar el CAE de **Nota de Crédito de e-Factura** con numeración disponible.
3. Pulsar **Vincular a otras sucursales**. La pantalla muestra un único rango con su numeración, la cantidad de números disponibles y el próximo número a utilizar.
4. Pulsar **Editar** sobre el rango.
5. Buscar la sucursal nueva y pulsar **Agregar**.
6. Pulsar **Guardar**.
7. Repetir la operación con el CAE de e-Factura y el de e-Ticket para completar la habilitación de la sucursal.

## Consideraciones importantes

- El vínculo se hace **CAE por CAE**: una sucursal nueva debe vincularse a cada tipo de CFE que vaya a emitir. Si falta alguno, al emitir ese tipo de documento aparecerá el rechazo *607 Ninguna CAE autorizada encontrada*.
- Si **no se pulsa Guardar**, la sucursal no queda vinculada aunque haya sido agregada en la pantalla.
- Compartir un CAE entre sucursales **no crea numeración nueva**: los números disponibles del rango se reparten entre las sucursales vinculadas. Cuando el rango se agota, hay que cargar un nuevo CAE (ver [¿Cómo cargar un CAE en InvoiCy?](../../frequently-asked-questions/electronic-billing)).
- Si un CAE **vence**, los vínculos a las sucursales dejan de ser útiles: hay que cargar el CAE nuevo, vincularlo nuevamente a cada sucursal y anular en Invoicy los números no utilizados del CAE vencido.
- Un usuario de Invoicy solo ve la sucursal nueva si está asociado a ella. Ver la sección *Usuarios de la Sucursal* del Panel de Control.
- Los cambios se hacen **fuera de Solop**: no se reflejan en el diccionario de Solop. En Solop debe existir además la configuración de la sucursal (organización, secuencia de documentos y emisor fiscal) para que los CFE se envíen al punto de emisión correcto.

## Ventanas relacionadas

- [Proceso de Facturación Electrónica](electronic-billing-process)
- [Facturación de Contingencia](contingency-billing)
- [Emisor Fiscal](fiscal-sender)
- [Enviar Factura al Emisor Fiscal](send-invoice-to-fiscal-sender)
- [Bitácora de Documento Electrónico](electronic-document-log)
- [Personalizar Mensajes de E-mail al Receptor del CFE (Invoicy)](customize-invoicy-email-messages)
